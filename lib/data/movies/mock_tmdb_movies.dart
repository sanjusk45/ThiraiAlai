import '../../models/movie/art_motif.dart';
import '../../models/movie/movie.dart';

final _never = DateTime(2000);

/// What the mock TMDB search can find: free Blender open movies plus a few
/// made-up Tamil titles. The real TMDB API replaces this list later.
final List<Movie> mockTmdbMovies = [
  Movie(
    id: 'tmdb-demo-1',
    title: 'Big Buck Bunny',
    releaseDate: DateTime(2008, 4, 10),
    language: 'English',
    rating: 6.5,
    genres: const ['Animation', 'Comedy'],
    overview: 'A gentle giant rabbit is bullied by three small rodents in the forest. '
        'When they go too far, he plans a very careful and very funny revenge.',
    motif: ArtMotif.forest,
    hue: 100,
    addedAt: _never,
  ),
  Movie(
    id: 'tmdb-demo-2',
    title: 'Sintel',
    releaseDate: DateTime(2010, 9, 27),
    language: 'English',
    rating: 7.3,
    genres: const ['Animation', 'Fantasy'],
    overview: 'A lonely girl befriends a baby dragon and loses him to the sky. '
        'She crosses snow, desert and years to find him again.',
    motif: ArtMotif.peaks,
    hue: 18,
    addedAt: _never,
  ),
  Movie(
    id: 'tmdb-demo-3',
    title: 'Tears of Steel',
    releaseDate: DateTime(2012, 9, 26),
    language: 'English',
    rating: 5.6,
    genres: const ['Sci-Fi', 'Action'],
    overview: 'A group of fighters and scientists gather in Amsterdam to undo one old heartbreak, '
        'because it is the reason the robots are attacking.',
    motif: ArtMotif.city,
    hue: 204,
    addedAt: _never,
  ),
  Movie(
    id: 'tmdb-demo-4',
    title: 'Spring',
    releaseDate: DateTime(2019, 4, 4),
    language: 'English',
    rating: 7.2,
    genres: const ['Animation', 'Fantasy'],
    overview: 'A shepherd girl and her dog climb into the mountains to face ancient spirits, '
        'so that winter can finally end.',
    motif: ArtMotif.forest,
    hue: 158,
    addedAt: _never,
  ),
  Movie(
    id: 'tmdb-demo-5',
    title: 'Alai Payanam',
    titleTamil: 'அலைப் பயணம்',
    releaseDate: DateTime(2026, 12, 4),
    language: 'Tamil',
    rating: 8.0,
    genres: const ['Adventure', 'Family'],
    overview: 'Four school friends restore a broken catamaran for one last summer race. '
        'The sea has other plans for the finish line.',
    motif: ArtMotif.waves,
    hue: 172,
    addedAt: _never,
  ),
  Movie(
    id: 'tmdb-demo-6',
    title: 'Pathai',
    titleTamil: 'பாதை',
    releaseDate: DateTime(2026, 7, 24),
    language: 'Tamil',
    rating: 7.7,
    genres: const ['Drama', 'Thriller'],
    overview: 'A bus conductor finds the same ticket on his seat every morning. '
        'It is for a stop that was closed twenty years ago.',
    motif: ArtMotif.road,
    hue: 36,
    addedAt: _never,
  ),
];
