import '../../models/movie/art_motif.dart';
import '../../models/movie/episode.dart';
import '../../models/movie/movie.dart';
import '../../models/movie/movie_quality.dart';
import '../../models/movie/title_kind.dart';

Episode _e(int season, int number, String title, [String audio = 'Tamil']) => Episode(
      season: season,
      number: number,
      title: title,
      qualities: [
        for (final (label, size) in const [('480p', '180 MB'), ('720p', '420 MB'), ('1080p', '950 MB')])
          MovieQuality(label: label, size: size, audio: audio, url: 'https://example.com/demo/s$season-e$number-$label.mp4'),
      ],
    );

/// Made-up web series for mock mode.
final List<Movie> mockSeries = [
  Movie(
    id: 's1',
    kind: TitleKind.series,
    title: 'Pattinam Diaries',
    titleTamil: 'பட்டினம் டைரீஸ்',
    releaseDate: DateTime(2026, 9, 12),
    language: 'Tamil',
    rating: 8.2,
    genres: const ['Drama', 'Comedy'],
    overview: 'Five strangers share one rented terrace in Chennai. '
        'Each episode opens the door of a different room.',
    motif: ArtMotif.city,
    hue: 196,
    trending: true,
    addedAt: DateTime(2026, 12, 6),
    episodes: [
      _e(1, 1, 'The Terrace'),
      _e(1, 2, 'Water Lorry'),
      _e(1, 3, 'Last Bus'),
      _e(2, 1, 'New Tenant'),
      _e(2, 2, 'Power Cut'),
    ],
  ),
  Movie(
    id: 's2',
    kind: TitleKind.series,
    title: 'Neela Theevu',
    titleTamil: 'நீலத் தீவு',
    releaseDate: DateTime(2025, 6, 20),
    language: 'Tamil',
    rating: 7.8,
    genres: const ['Mystery', 'Thriller'],
    overview: 'A survey team lands on an island that is missing from every map. '
        'By the second night, there is one person too many in the camp.',
    motif: ArtMotif.waves,
    hue: 248,
    addedAt: DateTime(2026, 11, 28),
    episodes: [_e(1, 1, 'Landfall'), _e(1, 2, 'Seven Tents'), _e(1, 3, 'Low Tide')],
  ),
  Movie(
    id: 's3',
    kind: TitleKind.series,
    title: 'Ghat Road',
    releaseDate: DateTime(2024, 10, 4),
    language: 'Malayalam',
    rating: 8.0,
    genres: const ['Crime'],
    overview: 'A small police post guards twelve hairpin bends. '
        'Every case starts at the same one.',
    motif: ArtMotif.road,
    hue: 44,
    addedAt: DateTime(2026, 11, 14),
    episodes: [_e(1, 1, 'Bend Nine', 'Dual Audio'), _e(1, 2, 'Fog', 'Dual Audio')],
  ),
];
