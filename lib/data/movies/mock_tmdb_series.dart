import '../../models/movie/art_motif.dart';
import '../../models/movie/movie.dart';
import '../../models/movie/title_kind.dart';

final _never = DateTime(2000);

/// What the mock TMDB search can find for "Add Web Series".
final List<Movie> mockTmdbSeries = [
  Movie(
    id: 'tmdb-demo-s1',
    kind: TitleKind.series,
    title: 'Caminandes',
    releaseDate: DateTime(2013, 3, 21),
    language: 'English',
    rating: 7.0,
    genres: const ['Animation', 'Comedy'],
    overview: 'Koro the llama wants one simple thing in each short episode. '
        'The road, the fence and the penguins of Patagonia do not agree.',
    motif: ArtMotif.peaks,
    hue: 30,
    addedAt: _never,
  ),
  Movie(
    id: 'tmdb-demo-s2',
    kind: TitleKind.series,
    title: 'Nila Veedu',
    titleTamil: 'நிலா வீடு',
    releaseDate: DateTime(2026, 8, 7),
    language: 'Tamil',
    rating: 7.9,
    genres: const ['Family', 'Mystery'],
    overview: 'A family moves into a house where the moon is visible from every window. '
        'Even from the rooms that have none.',
    motif: ArtMotif.forest,
    hue: 224,
    addedAt: _never,
  ),
];
