// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'empty_state.dart';
import 'copyable_text.dart';
import '../core/devlens_controller.dart';
import '../models/route_log.dart';

/// A view that displays a timeline of navigation events.
class TabRoutes extends StatelessWidget {
  /// Creates a [TabRoutes] widget.
  const TabRoutes({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<RouteLog>>(
      valueListenable: DevLensController.instance.routes,
      builder: (context, routes, child) {
        if (routes.isEmpty) {
          return const DevLensEmptyState(
            icon: Icons.alt_route_rounded,
            title: 'No Routes Tracked',
            message:
                'Add DevLens.routeObserver to your MaterialApp to track navigation.',
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: routes.length,
          itemBuilder: (context, index) {
            final route = routes[routes.length - 1 - index];
            final isLatest = index == 0;

            return IntrinsicHeight(
              child: Row(
                children: [
                  Column(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: isLatest ? Colors.blueAccent : Colors.white12,
                          shape: BoxShape.circle,
                          boxShadow: isLatest
                              ? [
                                  BoxShadow(
                                    color: Colors.blueAccent.withOpacity(0.4),
                                    blurRadius: 8,
                                  )
                                ]
                              : null,
                        ),
                      ),
                      if (index != routes.length - 1)
                        Expanded(
                          child: Container(
                            width: 1,
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            color: Colors.white.withOpacity(0.05),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CopyableText(
                            route.name,
                            style: TextStyle(
                              color: isLatest ? Colors.white : Colors.white54,
                              fontSize: 14,
                              fontWeight: isLatest
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              letterSpacing: -0.2,
                            ),
                            showCopyButton: true,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('HH:mm:ss').format(route.timestamp),
                            style: const TextStyle(
                              color: Colors.white24,
                              fontSize: 10,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
