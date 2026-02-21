import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

enum LogLevel {
  debug,
  info,
  warning,
  error,
}

class CivilianLogger {
  CivilianLogger._();

  static const bool _enableLogging = kDebugMode;

  /*
  |--------------------------------------------------------------------------
  | PUBLIC LOG METHODS
  |--------------------------------------------------------------------------
  */

  static void debug(String message, {String tag = 'APP'}) {
    _log(LogLevel.debug, message, tag: tag);
  }

  static void info(String message, {String tag = 'APP'}) {
    _log(LogLevel.info, message, tag: tag);
  }

  static void warning(String message, {String tag = 'APP'}) {
    _log(LogLevel.warning, message, tag: tag);
  }

  static void error(
    String message, {
    String tag = 'APP',
    Object? error,
    StackTrace? stackTrace,
  }) {
    _log(
      LogLevel.error,
      message,
      tag: tag,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /*
  |--------------------------------------------------------------------------
  | CORE LOGGER
  |--------------------------------------------------------------------------
  */

  static void _log(
    LogLevel level,
    String message, {
    required String tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!_enableLogging) return;

    final timestamp = DateTime.now().toIso8601String();
    final levelLabel = _levelLabel(level);

    final formattedMessage =
        '[$timestamp] [$levelLabel] [$tag] $message';

    developer.log(
      formattedMessage,
      name: tag,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /*
  |--------------------------------------------------------------------------
  | LEVEL LABEL
  |--------------------------------------------------------------------------
  */

  static String _levelLabel(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return 'DEBUG';
      case LogLevel.info:
        return 'INFO';
      case LogLevel.warning:
        return 'WARN';
      case LogLevel.error:
        return 'ERROR';
    }
  }
}