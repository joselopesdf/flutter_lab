
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

enum LogLevel { debug, info, warning, error }

/// Diário único da app. Regra de ouro: NUNCA registar dados pessoais
/// (emails, telefones, tokens, passwords).
class AppLogger {
  AppLogger._();

  /// Fica true só depois de o Firebase arrancar com sucesso.
  static bool crashlyticsEnabled = false;

  static void debug(String tag, String message) =>
      _log(LogLevel.debug, tag, message);

  static void info(String tag, String message) =>
      _log(LogLevel.info, tag, message);

  static void warning(String tag, String message) =>
      _log(LogLevel.warning, tag, message);


  static void error(
      String tag,
      String message,
      Object error,
      StackTrace stackTrace,
      ) {
    _log(LogLevel.error, tag, '$message → $error');
    if (crashlyticsEnabled) {
      FirebaseCrashlytics.instance.recordError(
        error,
        stackTrace,
        reason: '$tag: $message',
      );
    }
  }

  static void _log(LogLevel level, String tag, String message) {
    // Em release, os logs de debug não interessam: são ruído.
    if (level == LogLevel.debug && !kDebugMode) return;

    final line = '[${level.name.toUpperCase()}] $tag: $message';
    debugPrint(line);

    // O Crashlytics guarda as últimas linhas e mostra-as junto de cada erro.
    if (crashlyticsEnabled) FirebaseCrashlytics.instance.log(line);
  }
}