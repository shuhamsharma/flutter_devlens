import 'package:flutter/material.dart';
import 'floating_bubble.dart';
import '../widgets/devlens_panel.dart';
import '../core/devlens_controller.dart';

/// Manager for the DevLens overlay entry.
///
/// Handles the creation and insertion of the [OverlayEntry] into 
/// the application's [Overlay] stack.
class DevLensOverlay {
  static OverlayEntry? _entry;

  /// Displays the DevLens overlay on the screen.
  static void show() {
    if (_entry != null) return;

    final element = WidgetsBinding.instance.rootElement;
    if (element == null) return;

    _entry = OverlayEntry(
      builder: (context) => const _DevLensOverlayWrapper(),
    );

    final overlay = _findOverlay(element);
    if (overlay != null) {
      overlay.insert(_entry!);
    }
  }

  static OverlayState? _findOverlay(Element element) {
    OverlayState? overlay;
    element.visitChildElements((child) {
      if (overlay != null) return;
      if (child is StatefulElement && child.state is OverlayState) {
        overlay = child.state as OverlayState;
      } else {
        overlay = _findOverlay(child);
      }
    });
    return overlay;
  }
}

class _DevLensOverlayWrapper extends StatelessWidget {
  const _DevLensOverlayWrapper();

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          ValueListenableBuilder<bool>(
            valueListenable: DevLensController.instance.isPanelVisible,
            builder: (context, isVisible, child) {
              if (!isVisible) return const SizedBox.shrink();
              return const DevLensPanel();
            },
          ),
          const FloatingBubble(),
        ],
      ),
    );
  }
}
