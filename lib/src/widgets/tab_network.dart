// ignore_for_file: deprecated_member_use
import 'dart:convert';
import 'package:flutter/material.dart';
import 'empty_state.dart';
import '../core/devlens_controller.dart';
import '../models/network_log.dart';

/// A view that displays a detailed history of network requests.
class TabNetwork extends StatelessWidget {
  /// Creates a [TabNetwork] widget.
  const TabNetwork({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<NetworkLog>>(
      valueListenable: DevLensController.instance.networkLogs,
      builder: (context, logs, child) {
        if (logs.isEmpty) {
          return const DevLensEmptyState(
            icon: Icons.hub_rounded,
            title: 'No Network Traffic',
            message:
                'Add DevLensDioInterceptor to your Dio instance to track requests.',
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: logs.length,
          itemBuilder: (context, index) {
            final log = logs[logs.length - 1 - index];
            return _NetworkRequestCard(log: log);
          },
        );
      },
    );
  }
}

class _NetworkRequestCard extends StatefulWidget {
  final NetworkLog log;

  const _NetworkRequestCard({required this.log});

  @override
  State<_NetworkRequestCard> createState() => _NetworkRequestCardState();
}

class _NetworkRequestCardState extends State<_NetworkRequestCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final statusColor =
        _getStatusColor(widget.log.status, widget.log.statusCode);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color:
              _isExpanded ? Colors.blueAccent.withOpacity(0.3) : Colors.white10,
        ),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  _StatusBadge(
                    status: widget.log.status,
                    code: widget.log.statusCode,
                    color: statusColor,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.log.displayUrl,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.2,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Text(
                              widget.log.method.toUpperCase(),
                              style: TextStyle(
                                color: Colors.blueAccent.shade100,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                            if (widget.log.duration != null) ...[
                              const SizedBox(width: 8),
                              Container(
                                width: 2,
                                height: 2,
                                decoration: const BoxDecoration(
                                  color: Colors.white10,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${widget.log.duration!.inMilliseconds}ms',
                                style: const TextStyle(
                                  color: Colors.white38,
                                  fontSize: 10,
                                  fontFamily: 'monospace',
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: Colors.white24,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded) _buildDetails(),
        ],
      ),
    );
  }

  Widget _buildDetails() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _DetailSection(title: 'Full URL', content: widget.log.url),
          if (widget.log.requestHeaders.isNotEmpty)
            _DetailSection(
              title: 'Request Headers',
              content: _formatJson(widget.log.requestHeaders),
              isCode: true,
            ),
          if (widget.log.requestBody != null)
            _DetailSection(
              title: 'Request Body',
              content: _formatJson(widget.log.requestBody),
              isCode: true,
            ),
          if (widget.log.responseHeaders?.isNotEmpty ?? false)
            _DetailSection(
              title: 'Response Headers',
              content: _formatJson(widget.log.responseHeaders!),
              isCode: true,
            ),
          if (widget.log.responseBody != null)
            _DetailSection(
              title: 'Response Body',
              content: _formatJson(widget.log.responseBody),
              isCode: true,
            ),
        ],
      ),
    );
  }

  String _formatJson(dynamic object) {
    try {
      if (object is String) return object;
      return const JsonEncoder.withIndent('  ').convert(object);
    } catch (_) {
      return object.toString();
    }
  }

  Color _getStatusColor(NetworkStatus status, int? code) {
    if (status == NetworkStatus.pending) return Colors.orangeAccent;
    if (code != null && code >= 200 && code < 300) return Colors.greenAccent;
    return Colors.redAccent;
  }
}

class _StatusBadge extends StatelessWidget {
  final NetworkStatus status;
  final int? code;
  final Color color;

  const _StatusBadge({required this.status, this.code, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Center(
        child: Text(
          status == NetworkStatus.pending ? '...' : (code?.toString() ?? 'ERR'),
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final String content;
  final bool isCode;

  const _DetailSection({
    required this.title,
    required this.content,
    this.isCode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.blueAccent,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              content,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 11,
                fontFamily: isCode ? 'monospace' : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
