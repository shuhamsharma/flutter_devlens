import 'package:flutter/foundation.dart';

enum LogType { info, warning, error }

class DevLog {
  final String message;
  final LogType type;
  final DateTime timestamp;

  DevLog({
    required this.message,
    required this.type,
    required this.timestamp,
  });

  String get typeLabel {
    switch (type) {
      case LogType.info:
        return 'INFO';
      case LogType.warning:
        return 'WARN';
      case LogType.error:
        return 'ERR';
    }
  }
}
