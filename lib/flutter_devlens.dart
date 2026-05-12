

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'src/core/devlens_controller.dart';
import 'src/models/dev_log.dart';
import 'src/overlay/devlens_overlay.dart';
import 'src/routes/devlens_route_observer.dart';

export 'src/models/dev_log.dart';
export 'src/models/network_log.dart';
export 'src/inspector/devlens_dio_interceptor.dart';
export 'src/routes/devlens_route_observer.dart';

/// The main entry point for the DevLens debugging toolkit.
///
/// Provides methods to initialize the overlay and log custom messages.
class DevLens {
  /// Navigation observer to track route changes in the [MaterialApp].
  ///
  /// Add this to your [MaterialApp.navigatorObservers] or GoRouter observers.
  static final DevLensRouteObserver routeObserver = DevLensRouteObserver();

  /// Initializes the DevLens overlay system.
  ///
  /// By default, it only activates in debug mode. Use [forceEnable] to
  /// enable it in profile or release builds (not recommended for production).
  /// Should be called before [runApp] or in the root widget's initState.
  static void initialize({bool forceEnable = false}) {
    if (!kDebugMode && !forceEnable) return;

    WidgetsFlutterBinding.ensureInitialized();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _tryShow();
    });
  }

  static void _tryShow() {
    try {
      DevLensOverlay.show();
    } catch (e) {
      // If root element is not ready, retry after next frame
      WidgetsBinding.instance.addPostFrameCallback((_) => _tryShow());
    }
  }

  /// Appends a custom log entry to the DevLens logs panel.
  ///
  /// Useful for tracking application state transitions or events.
  static void log(String message, {LogType type = LogType.info}) {
    DevLensController.instance.log(message, type: type);
  }

  /// Convenience method for logging warning messages.
  static void warn(String message) {
    log(message, type: LogType.warning);
  }

  /// Convenience method for logging error messages.
  static void error(String message) {
    log(message, type: LogType.error);
  }
}
