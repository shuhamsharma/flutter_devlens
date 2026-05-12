import 'package:flutter/material.dart';
import '../models/dev_log.dart';
import '../models/route_log.dart';
import '../models/network_log.dart';

/// Internal controller that manages the state of the DevLens overlay.
///
/// Holds the lists of logs, routes, and network requests, and handles
/// updating them through various interceptors and observers.
class DevLensController {
  DevLensController._();

  /// Singleton instance of the [DevLensController].
  static final DevLensController instance = DevLensController._();

  /// Observable list of application logs.
  final ValueNotifier<List<DevLog>> logs = ValueNotifier<List<DevLog>>([]);

  /// Observable list of navigation route history.
  final ValueNotifier<List<RouteLog>> routes =
      ValueNotifier<List<RouteLog>>([]);

  /// Observable list of network request logs.
  final ValueNotifier<List<NetworkLog>> networkLogs =
      ValueNotifier<List<NetworkLog>>([]);

  /// Whether the DevLens debug panel is currently open.
  final ValueNotifier<bool> isPanelVisible = ValueNotifier<bool>(false);

  /// Records a new log entry.
  void log(String message, {LogType type = LogType.info}) {
    final newLog = DevLog(
      message: message,
      type: type,
      timestamp: DateTime.now(),
    );
    logs.value = [...logs.value, newLog];
  }

  /// Records a navigation event.
  void trackRoute(String? name) {
    if (name == null) return;
    final newRoute = RouteLog(
      name: name,
      timestamp: DateTime.now(),
    );
    routes.value = [...routes.value, newRoute];
  }

  /// Adds a new network log to the history.
  void addNetworkLog(NetworkLog log) {
    final current = networkLogs.value;
    if (current.length >= 100) {
      networkLogs.value = [...current.sublist(1), log];
    } else {
      networkLogs.value = [...current, log];
    }
  }

  /// Updates an existing network log with response data.
  void updateNetworkLog(
    String id, {
    int? statusCode,
    dynamic responseBody,
    Map<String, dynamic>? responseHeaders,
    NetworkStatus? status,
  }) {
    final index = networkLogs.value.indexWhere((l) => l.id == id);
    if (index != -1) {
      final log = networkLogs.value[index];
      log.statusCode = statusCode ?? log.statusCode;
      log.responseBody = responseBody ?? log.responseBody;
      log.responseHeaders = responseHeaders ?? log.responseHeaders;
      log.status = status ?? log.status;
      log.endTime = DateTime.now();
      networkLogs.value = List.from(networkLogs.value);
    }
  }

  /// Toggles the visibility of the debug panel.
  void togglePanel() {
    isPanelVisible.value = !isPanelVisible.value;
  }
}
