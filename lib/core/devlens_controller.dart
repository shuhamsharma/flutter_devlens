import 'package:flutter/material.dart';
import '../models/dev_log.dart';
import '../models/route_log.dart';
import '../models/network_log.dart';

class DevLensController {
  DevLensController._();
  static final DevLensController instance = DevLensController._();

  final ValueNotifier<List<DevLog>> logs = ValueNotifier<List<DevLog>>([]);
  final ValueNotifier<List<RouteLog>> routes =
      ValueNotifier<List<RouteLog>>([]);
  final ValueNotifier<List<NetworkLog>> networkLogs =
      ValueNotifier<List<NetworkLog>>([]);
  final ValueNotifier<bool> isPanelVisible = ValueNotifier<bool>(false);

  void log(String message, {LogType type = LogType.info}) {
    final newLog = DevLog(
      message: message,
      type: type,
      timestamp: DateTime.now(),
    );
    logs.value = [...logs.value, newLog];
  }

  void trackRoute(String? name) {
    if (name == null) return;
    final newRoute = RouteLog(
      name: name,
      timestamp: DateTime.now(),
    );
    routes.value = [...routes.value, newRoute];
  }

  void addNetworkLog(NetworkLog log) {
    final current = networkLogs.value;
    if (current.length >= 100) {
      networkLogs.value = [...current.sublist(1), log];
    } else {
      networkLogs.value = [...current, log];
    }
  }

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

  void togglePanel() {
    isPanelVisible.value = !isPanelVisible.value;
  }
}
