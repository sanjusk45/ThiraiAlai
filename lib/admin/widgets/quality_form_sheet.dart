import 'package:material_ui/material_ui.dart';

import '../../models/movie/movie_quality.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/section_title.dart';
import 'pill_group.dart';

/// Quality, file size, audio track and direct download URL.
class QualityFormSheet extends StatefulWidget {
  /// Qualities the movie already has; these cannot be picked again.
  final Set<String> taken;
  const QualityFormSheet({super.key, required this.taken});

  static Future<MovieQuality?> show(BuildContext context, {required Set<String> taken}) {
    return showModalBottomSheet<MovieQuality>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      showDragHandle: true,
      builder: (_) => QualityFormSheet(taken: taken),
    );
  }

  @override
  State<QualityFormSheet> createState() => _QualityFormSheetState();
}

class _QualityFormSheetState extends State<QualityFormSheet> {
  final _form = GlobalKey<FormState>();
  final _size = TextEditingController();
  final _url = TextEditingController();
  late String _label = MovieQuality.labels.firstWhere((l) => !widget.taken.contains(l));
  String _audio = MovieQuality.audioTracks.first;

  @override
  void dispose() {
    _size.dispose();
    _url.dispose();
    super.dispose();
  }

  String? _checkSize(String? v) =>
      MovieQuality.parseSizeMb(v ?? '') == null ? 'Write it like 480 MB or 1.4 GB' : null;

  String? _checkUrl(String? v) {
    final uri = Uri.tryParse((v ?? '').trim());
    final ok = uri != null && uri.isScheme('https') && uri.host.contains('.');
    return ok ? null : 'Paste a full link that starts with https://';
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    Navigator.pop(
      context,
      MovieQuality(label: _label, size: _size.text.trim().toUpperCase(), audio: _audio, url: _url.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SectionTitle('Add quality'),
            const SizedBox(height: 16),
            PillGroup(
              title: 'Quality',
              options: MovieQuality.labels,
              disabled: widget.taken,
              selected: _label,
              onSelect: (v) => setState(() => _label = v),
            ),
            const SizedBox(height: 16),
            PillGroup(
              title: 'Audio track',
              options: MovieQuality.audioTracks,
              selected: _audio,
              onSelect: (v) => setState(() => _audio = v),
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: _size,
              validator: _checkSize,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'File size', hintText: '1.4 GB'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _url,
              validator: _checkUrl,
              keyboardType: TextInputType.url,
              autocorrect: false,
              onFieldSubmitted: (_) => _save(),
              decoration: const InputDecoration(labelText: 'Direct download URL', hintText: 'https://'),
            ),
            const SizedBox(height: 20),
            FilledButton(onPressed: _save, child: const Text('Add')),
          ],
        ),
      ),
    );
  }
}
