import 'package:firebase_core/firebase_core.dart';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lab/core/logging/app_logger.dart';
import 'package:flutter_lab/firebase_options.dart';
import 'package:flutter_lab/ui/flutter_lab.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  binding.deferFirstFrame();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // Erros do Flutter (por exemplo, dentro de um build) → Crashlytics
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

    // Erros assíncronos que ninguém apanhou (como o do UpdateGate!) → Crashlytics
    binding.platformDispatcher.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };

    AppLogger.crashlyticsEnabled = true;
    AppLogger.info('ARRANQUE', 'Firebase e Crashlytics prontos');
  } catch (error, stackTrace) {
    AppLogger.error('ARRANQUE', 'Firebase falhou, a app continua sem ele',
        error, stackTrace);
  }

  runApp(const ProviderScope(child: FlutterLabApp()));
}