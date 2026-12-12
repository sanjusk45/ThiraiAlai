import 'package:material_ui/material_ui.dart';

import '../../../theme/app_colors.dart';

/// Trending switch, rights check and the Publish button.
class PublishSection extends StatefulWidget {
  final bool canPublish;

  /// Shown while [canPublish] is false.
  final String hint;
  final Future<void> Function(bool trending) onPublish;
  const PublishSection({super.key, required this.canPublish, required this.hint, required this.onPublish});

  @override
  State<PublishSection> createState() => _PublishSectionState();
}

class _PublishSectionState extends State<PublishSection> {
  bool _trending = false;
  bool _hasRights = false;
  bool _busy = false;

  Future<void> _publish() async {
    setState(() => _busy = true);
    await widget.onPublish(_trending);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final ready = widget.canPublish && _hasRights && !_busy;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Show in Trending'),
          value: _trending,
          onChanged: (v) => setState(() => _trending = v),
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          title: const Text('I have the right to share these files'),
          value: _hasRights,
          onChanged: (v) => setState(() => _hasRights = v ?? false),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: ready ? _publish : null,
          icon: const Icon(Icons.publish_rounded, size: 20),
          label: const Text('Publish'),
        ),
        if (!widget.canPublish)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(widget.hint, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: AppColors.textMuted)),
          ),
      ],
    );
  }
}
