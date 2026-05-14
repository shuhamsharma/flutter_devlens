// ignore_for_file: deprecated_member_use
import 'dart:io';
import 'package:flutter/material.dart';
import 'copyable_text.dart';

/// A view that displays device hardware and display metrics.
class TabDeviceInfo extends StatelessWidget {
  /// Creates a [TabDeviceInfo] widget.
  const TabDeviceInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildInfoGroup('Display', [
          _InfoRow(
              label: 'Width',
              value: '${mediaQuery.size.width.toStringAsFixed(1)} px'),
          _InfoRow(
              label: 'Height',
              value: '${mediaQuery.size.height.toStringAsFixed(1)} px'),
          _InfoRow(
              label: 'Pixel Ratio',
              value: mediaQuery.devicePixelRatio.toString()),
          _InfoRow(label: 'Orientation', value: mediaQuery.orientation.name),
        ]),
        const SizedBox(height: 24),
        _buildInfoGroup('Platform', [
          _InfoRow(label: 'OS', value: Platform.operatingSystem),
          _InfoRow(label: 'OS Version', value: Platform.operatingSystemVersion),
          _InfoRow(label: 'Locale', value: Platform.localeName),
        ]),
      ],
    );
  }

  Widget _buildInfoGroup(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            color: Colors.blueAccent,
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.03),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.05)),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white38, fontSize: 13),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: CopyableText(
                value,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontFamily: 'monospace',
                ),
                showCopyButton: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
