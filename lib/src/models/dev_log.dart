/// Severity levels for application logs.
enum LogType {
  /// General information and events.
  info,

  /// Potential issues that don't break functionality.
  warning,

  /// Critical failures or exceptions.
  error,
}

/// Represents a single application log entry.
class DevLog {
  /// The textual content of the log.
  final String message;

  /// The severity level of this log.
  final LogType type;

  /// The exact time when this log was created.
  final DateTime timestamp;

  /// Creates a new [DevLog] entry.
  DevLog({
    required this.message,
    required this.type,
    required this.timestamp,
  });

  /// Returns a short string representation of the [type].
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
