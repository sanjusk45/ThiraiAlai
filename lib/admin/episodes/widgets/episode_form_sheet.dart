import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../models/movie/episode.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/common/section_title.dart';

/// Season, episode number and name. Suggests the next number.
class EpisodeFormSheet extends StatefulWidget {
  final List<Episode> existing;
  const EpisodeFormSheet({super.key, required this.existing});

  static Future<Episode?> show(BuildContext context, {required List<Episode> existing}) {
    return showModalBottomSheet<Episode>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      showDragHandle: true,
      builder: (_) => EpisodeFormSheet(existing: existing),
    );
  }

  @override
  State<EpisodeFormSheet> createState() => _EpisodeFormSheetState();
}

class _EpisodeFormSheetState extends State<EpisodeFormSheet> {
  final _form = GlobalKey<FormState>();
  late final _last = widget.existing.isEmpty ? null : Episode.sorted(widget.existing).last;
  late final _season = TextEditingController(text: '${_last?.season ?? 1}');
  late final _number = TextEditingController(text: '${(_last?.number ?? 0) + 1}');
  final _title = TextEditingController();

  @override
  void dispose() {
    _season.dispose();
    _number.dispose();
    _title.dispose();
    super.dispose();
  }

  String? _checkNumber(String? v) => (int.tryParse(v ?? '') ?? 0) < 1 ? 'Enter 1 or more' : null;

  String? _checkEpisode(String? v) {
    final error = _checkNumber(v);
    if (error != null) return error;
    final taken = widget.existing.any((e) => e.season == int.tryParse(_season.text) && e.number == int.parse(v!));
    return taken ? 'Already added' : null;
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    final number = int.parse(_number.text);
    final title = _title.text.trim();
    Navigator.pop(
      context,
      Episode(season: int.parse(_season.text), number: number, title: title.isEmpty ? 'Episode $number' : title),
    );
  }

  Widget _numberField(String label, TextEditingController c, FormFieldValidator<String> check) => Expanded(
        child: TextFormField(
          controller: c,
          validator: check,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)],
          decoration: InputDecoration(labelText: label),
        ),
      );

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
            const SectionTitle('New episode'),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                _numberField('Season', _season, _checkNumber),
                _numberField('Episode', _number, _checkEpisode),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _title,
              onFieldSubmitted: (_) => _save(),
              decoration: const InputDecoration(labelText: 'Episode name (optional)'),
            ),
            const SizedBox(height: 20),
            FilledButton(onPressed: _save, child: const Text('Save episode')),
          ],
        ),
      ),
    );
  }
}
