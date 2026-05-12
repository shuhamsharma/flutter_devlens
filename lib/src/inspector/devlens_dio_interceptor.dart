import 'package:dio/dio.dart';
import '../core/devlens_controller.dart';
import '../models/network_log.dart';

/// A [Dio] interceptor that automatically records network traffic for DevLens.
///
/// Add this to your [Dio] instance to enable network inspection:
/// ```dart
/// final dio = Dio();
/// dio.interceptors.add(DevLensDioInterceptor());
/// ```
class DevLensDioInterceptor extends Interceptor {
  final Map<int, String> _requestIds = {};

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    _requestIds[options.hashCode] = id;

    final log = NetworkLog(
      id: id,
      url: options.uri.toString(),
      method: options.method,
      requestHeaders: options.headers,
      requestBody: options.data,
      startTime: DateTime.now(),
    );

    DevLensController.instance.addNetworkLog(log);
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final id = _requestIds.remove(response.requestOptions.hashCode);
    if (id != null) {
      DevLensController.instance.updateNetworkLog(
        id,
        statusCode: response.statusCode,
        responseBody: response.data,
        responseHeaders: response.headers.map,
        status: NetworkStatus.success,
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final id = _requestIds.remove(err.requestOptions.hashCode);
    if (id != null) {
      DevLensController.instance.updateNetworkLog(
        id,
        statusCode: err.response?.statusCode,
        responseBody: err.response?.data ?? err.message,
        responseHeaders: err.response?.headers.map,
        status: NetworkStatus.error,
      );
    }
    handler.next(err);
  }
}
