import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A widget that displays text and allows users to copy it.
///
/// Shows a copy button on hover/tap and provides visual feedback
/// when text is copied to clipboard.
class CopyableText extends StatefulWidget {
  /// The text content to display and copy.
  final String text;

  /// Text style for the displayed content.
  final TextStyle? style;

  /// Maximum number of lines for text display.
  final int? maxLines;

  /// Text overflow behavior.
  final TextOverflow overflow;

  /// Whether to show the copy button inline.
  final bool showCopyButton;

  /// Optional callback when text is copied.
  final VoidCallback? onCopied;

  /// Creates a [CopyableText] widget.
  const CopyableText(
    this.text, {
    super.key,
    this.style,
    this.maxLines,
    this.overflow = TextOverflow.ellipsis,
    this.showCopyButton = true,
    this.onCopied,
  });

  @override
  State<CopyableText> createState() => _CopyableTextState();
}

class _CopyableTextState extends State<CopyableText> {
  bool _showFeedback = false;

  void _copyToClipboard() async {
    await Clipboard.setData(ClipboardData(text: widget.text));
    setState(() => _showFeedback = true);
    widget.onCopied?.call();

    // Reset feedback after 1.5 seconds
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() => _showFeedback = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: _copyToClipboard,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: _showFeedback
                ? Colors.greenAccent.withOpacity(0.1)
                : Colors.transparent,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  widget.text,
                  style: widget.style,
                  maxLines: widget.maxLines,
                  overflow: widget.overflow,
                ),
              ),
              if (widget.showCopyButton) ...[
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: GestureDetector(
                    onTap: _copyToClipboard,
                    child: Tooltip(
                      message: _showFeedback ? 'Copied!' : 'Copy to clipboard',
                      child: Icon(
                        _showFeedback ? Icons.check : Icons.content_copy,
                        size: 14,
                        color:
                            _showFeedback ? Colors.greenAccent : Colors.white38,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// A widget for displaying code/JSON content with copy functionality.
///
/// Provides enhanced styling for monospace content and easy copying.
class CopyableCodeBlock extends StatefulWidget {
  /// The code/JSON content to display.
  final String content;

  /// Optional callback when content is copied.
  final VoidCallback? onCopied;

  /// Creates a [CopyableCodeBlock] widget.
  const CopyableCodeBlock({super.key, required this.content, this.onCopied});

  @override
  State<CopyableCodeBlock> createState() => _CopyableCodeBlockState();
}

class _CopyableCodeBlockState extends State<CopyableCodeBlock> {
  bool _showFeedback = false;

  void _copyToClipboard() async {
    await Clipboard.setData(ClipboardData(text: widget.content));
    setState(() => _showFeedback = true);
    widget.onCopied?.call();

    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() => _showFeedback = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black26,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _showFeedback
                  ? Colors.greenAccent.withOpacity(0.3)
                  : Colors.transparent,
            ),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              widget.content,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
                fontFamily: 'monospace',
                height: 1.4,
              ),
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: _copyToClipboard,
            child: Tooltip(
              message: _showFeedback ? 'Copied!' : 'Copy to clipboard',
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Icon(
                  _showFeedback ? Icons.check : Icons.content_copy,
                  size: 14,
                  color: _showFeedback ? Colors.greenAccent : Colors.white54,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
