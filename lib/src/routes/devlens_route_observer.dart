import 'package:flutter/material.dart';
import '../core/devlens_controller.dart';

/// A [RouteObserver] that tracks navigation events for DevLens.
///
/// Automatically records route pushes and replacements to provide a
/// navigation history timeline in the DevLens panel.
class DevLensRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    if (route is PageRoute) {
      _track(route);
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (newRoute is PageRoute) {
      _track(newRoute);
    }
  }

  void _track(PageRoute<dynamic> route) {
    final name = route.settings.name ?? 'Unknown Route';
    DevLensController.instance.trackRoute(name);
  }
}
