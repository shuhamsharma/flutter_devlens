// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'empty_state.dart';
import 'copyable_text.dart';
import '../core/devlens_controller.dart';
import '../models/dev_log.dart';

/// A view that displays a formatted list of application logs.
class TabLogger extends StatelessWidget {
  /// Creates a [TabLogger] widget.
  const TabLogger({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<DevLog>>(
      valueListenable: DevLensController.instance.logs,
      builder: (context, logs, child) {
        if (logs.isEmpty) {
          return const DevLensEmptyState(
            icon: Icons.notes_rounded,
            title: 'No Logs',
            message: 'Use DevLens.log() to record messages from your app.',
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: logs.length,
          separatorBuilder: (_, __) =>
              const Divider(color: Colors.white10, height: 1),
          itemBuilder: (context, index) {
            final log = logs[logs.length - 1 - index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _LogTypeBadge(type: log.type),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('HH:mm:ss.SSS').format(log.timestamp),
                        style: const TextStyle(
                          color: Colors.white38,
                          fontSize: 10,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  CopyableText(
                    log.message,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      height: 1.4,
                    ),
                    showCopyButton: true,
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

class _LogTypeBadge extends StatelessWidget {
  final LogType type;

  const _LogTypeBadge({required this.type});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (type) {
      case LogType.info:
        color = Colors.blueAccent;
        break;
      case LogType.warning:
        color = Colors.orangeAccent;
        break;
      case LogType.error:
        color = Colors.redAccent;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withOpacity(0.3), width: 0.5),
      ),
      child: Text(
        type.name.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
