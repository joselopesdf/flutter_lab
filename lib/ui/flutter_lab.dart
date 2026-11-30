import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';

import '../core/logging/app_logger.dart';

import '../domain/models/startup_destination.dart';
import 'intro/intro_screen.dart';

import 'update/update_gate.dart';

class FlutterLabApp extends StatelessWidget {
  const FlutterLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D1B2A)),
      ),
      home: IntroScreen(
        onLogoReady: WidgetsBinding.instance.allowFirstFrame,

        destinationBuilder: (destination) => UpdateGate(
          child: switch (destination) {
            StartupDestination.onboarding =>
            const _PlaceholderScreen(title: 'Onboarding'),
            StartupDestination.home => const _PlaceholderScreen(title: 'Home'),
          },
        ),

      ),
    );
  }
}


class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title),
            // TEMPORÁRIO (Etapa 6): botões para testar o logger e o Crashlytics.
            if (kDebugMode) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  try {
                    throw StateError('Teste: erro tratado (não fatal)');
                  } catch (e, s) {
                    AppLogger.error('TESTE', 'botão de erro', e, s);
                  }
                },
                child: const Text('1. Erro não fatal'),
              ),
              ElevatedButton(
                onPressed: () => FirebaseCrashlytics.instance.crash(),
                child: const Text('2. Crash fatal'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}