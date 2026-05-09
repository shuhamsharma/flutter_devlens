enum NetworkStatus { pending, success, error }

class NetworkLog {
  final String id;
  final String url;
  final String method;
  final Map<String, dynamic> requestHeaders;
  final dynamic requestBody;
  final Map<String, dynamic>? responseHeaders;
  final dynamic responseBody;
  final int? statusCode;
  final DateTime startTime;
  DateTime? endTime;
  NetworkStatus status;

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

  Duration? get duration => endTime?.difference(startTime);

  String get displayUrl {
    try {
      final uri = Uri.parse(url);
      return uri.path.isEmpty ? url : uri.path;
    } catch (_) {
      return url;
    }
  }
}
