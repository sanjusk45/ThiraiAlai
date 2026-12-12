/// One downloadable file of a movie, e.g. 720p / 1.3 GB / Tamil.
class MovieQuality {
  static const labels = ['480p', '720p', '1080p', '4K'];
  static const audioTracks = ['Tamil', 'Dual Audio', 'Tamil + Org Audio', 'English'];

  final String label;
  final String size;
  final String audio;
  final String url;

  const MovieQuality({required this.label, required this.size, required this.audio, required this.url});

  static final _sizePattern = RegExp(r'^(\d+(?:\.\d+)?)\s*(MB|GB)$', caseSensitive: false);

  /// "1.4 GB" -> 1433.6. Null when the text is not a valid size.
  static double? parseSizeMb(String text) {
    final m = _sizePattern.firstMatch(text.trim());
    if (m == null) return null;
    final value = double.parse(m.group(1)!);
    if (value <= 0) return null;
    return m.group(2)!.toUpperCase() == 'GB' ? value * 1024 : value;
  }

  double get sizeMb => parseSizeMb(size) ?? 0;

  /// Lowest quality first.
  static List<MovieQuality> sorted(Iterable<MovieQuality> list) =>
      list.toList()..sort((a, b) => labels.indexOf(a.label).compareTo(labels.indexOf(b.label)));

  Map<String, dynamic> toJson() => {'label': label, 'size': size, 'audio': audio, 'url': url};

  factory MovieQuality.fromJson(Map<String, dynamic> j) => MovieQuality(
        label: j['label'] as String,
        size: j['size'] as String,
        audio: j['audio'] as String,
        url: j['url'] as String,
      );
}
