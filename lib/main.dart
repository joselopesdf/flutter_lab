import 'package:flutter/material.dart';
import 'package:flutter_lab/ui/flutter_lab.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import 'package:firebase_core/firebase_core.dart';

import 'package:flutter_lab/firebase_options.dart';


Future<void> main() async {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  binding.deferFirstFrame();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ProviderScope(child: FlutterLabApp()));
}