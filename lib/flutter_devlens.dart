library flutter_devlens;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'core/devlens_controller.dart';
import 'models/dev_log.dart';
import 'overlay/devlens_overlay.dart';
import 'routes/devlens_route_observer.dart';
import 'inspector/devlens_dio_interceptor.dart';
import 'models/network_log.dart';

export 'models/dev_log.dart';
export 'models/network_log.dart';
export 'inspector/devlens_dio_interceptor.dart';

class DevLens {
  static final DevLensRouteObserver routeObserver = DevLensRouteObserver();

  /// Initializes DevLens and attaches the overlay to the application.
  /// Should be called before [runApp] or in the first screen.
  /// Only active in debug mode by default.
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

  /// Add a log entry to the DevLens panel.
  static void log(String message, {LogType type = LogType.info}) {
    DevLensController.instance.log(message, type: type);
  }

  /// Warning log shorthand.
  static void warn(String message) {
    log(message, type: LogType.warning);
  }

  /// Error log shorthand.
  static void error(String message) {
    log(message, type: LogType.error);
  }
}
