/// States of a network request.
enum NetworkStatus {
  /// Request is currently in flight.
  pending,

  /// Request completed successfully.
  success,

  /// Request failed with an error.
  error,
}

/// Detailed record of a network request/response transaction.
class NetworkLog {
  /// Unique identifier for this request.
  final String id;

  /// The full destination URL.
  final String url;

  /// HTTP method used (GET, POST, etc.).
  final String method;

  /// Map of headers sent with the request.
  final Map<String, dynamic> requestHeaders;

  /// The payload sent with the request.
  final dynamic requestBody;

  /// Map of headers received in the response.
  Map<String, dynamic>? responseHeaders;

  /// The payload received in the response.
  dynamic responseBody;

  /// HTTP status code of the response.
  int? statusCode;

  /// The exact time when the request started.
  final DateTime startTime;

  /// The exact time when the response was received.
  DateTime? endTime;

  /// Current status of the request.
  NetworkStatus status;

  /// Creates a new [NetworkLog] entry.
  NetworkLog({
    required this.id,
    required this.url,
    required this.method,
    required this.requestHeaders,
    this.requestBody,
    this.responseHeaders,
    this.responseBody,
    this.statusCode,
    required this.startTime,
    this.endTime,
    this.status = NetworkStatus.pending,
  });

  /// The total time taken for the request to complete.
  Duration? get duration => endTime?.difference(startTime);

  /// Returns a shortened version of the URL (path only) for display purposes.
  String get displayUrl {
    try {
      final uri = Uri.parse(url);
      return uri.path.isEmpty ? url : uri.path;
    } catch (_) {
      return url;
    }
  }
}
