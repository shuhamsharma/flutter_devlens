// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../widgets/devlens_panel.dart';
import '../core/devlens_controller.dart';

/// The floating, draggable bubble that serves as the entry point for DevLens.
///
/// Tapping this bubble toggles the visibility of the [DevLensPanel].
class FloatingBubble extends StatefulWidget {
  /// Creates a [FloatingBubble] widget.
  const FloatingBubble({super.key});

  @override
  State<FloatingBubble> createState() => _FloatingBubbleState();
}

class _FloatingBubbleState extends State<FloatingBubble> {
  Offset _offset = const Offset(20, 100);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: _offset.dx,
      top: _offset.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _offset += details.delta;
          });
        },
        onTap: () => DevLensController.instance.togglePanel(),
        child: ValueListenableBuilder<bool>(
          valueListenable: DevLensController.instance.isPanelVisible,
          builder: (context, isVisible, child) {
            return AnimatedScale(
              scale: isVisible ? 0.9 : 1.0,
              duration: const Duration(milliseconds: 200),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: isVisible
                      ? [
                          BoxShadow(
                            color: Colors.blueAccent.withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
                child: child!,
              ),
            );
          },
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF2D2D2D), Color(0xFF1A1A1A)],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.terminal_rounded,
                color: Colors.blueAccent.shade100,
                size: 28,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
