/// Represents a navigation event in the application.
class RouteLog {
  /// The name of the route (as defined in the navigator).
  final String name;

  /// The exact time when this route was navigated to.
  final DateTime timestamp;

  /// Creates a new [RouteLog] entry.
  RouteLog({
    required this.name,
    required this.timestamp,
  });
}
