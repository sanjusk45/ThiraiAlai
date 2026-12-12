import '../../models/movie/art_motif.dart';
import '../../models/movie/movie.dart';
import '../../models/movie/movie_quality.dart';

MovieQuality _q(String label, String size, [String audio = 'Tamil']) =>
    MovieQuality(label: label, size: size, audio: audio, url: 'https://example.com/demo/$label.mp4');

/// Made-up movies that fill the app until the backend is ready.
final List<Movie> mockMovies = [
  Movie(
    id: 'm1',
    title: 'Kadal Osai',
    titleTamil: 'கடல் ஓசை',
    releaseDate: DateTime(2026, 11, 20),
    language: 'Tamil',
    rating: 8.4,
    genres: const ['Drama', 'Adventure'],
    overview: 'A young fisherman hears his missing father\'s song on an old radio. '
        'He takes the family boat past the reef nobody crosses. '
        'What he finds there changes his whole village.',
    motif: ArtMotif.waves,
    hue: 186,
    trending: true,
    addedAt: DateTime(2026, 12, 10),
    qualities: [_q('480p', '480 MB'), _q('720p', '1.3 GB'), _q('1080p', '2.6 GB', 'Tamil + Org Audio')],
  ),
  Movie(
    id: 'm2',
    title: 'Iravu Nagaram',
    titleTamil: 'இரவு நகரம்',
    releaseDate: DateTime(2026, 10, 9),
    language: 'Tamil',
    rating: 7.9,
    genres: const ['Action', 'Thriller'],
    overview: 'A night-shift cab driver picks up a passenger who is not supposed to be alive. '
        'By sunrise, half the city is looking for both of them.',
    motif: ArtMotif.city,
    hue: 268,
    trending: true,
    addedAt: DateTime(2026, 12, 8),
    qualities: [_q('480p', '450 MB'), _q('720p', '1.2 GB'), _q('1080p', '2.4 GB'), _q('4K', '6.8 GB', 'Dual Audio')],
  ),
  Movie(
    id: 'm3',
    title: 'Malai Kaatru',
    titleTamil: 'மலைக் காற்று',
    releaseDate: DateTime(2025, 8, 15),
    language: 'Tamil',
    rating: 8.1,
    genres: const ['Romance', 'Drama'],
    overview: 'A tea-estate doctor and a travelling photographer keep missing each other by one bus. '
        'Their letters do the meeting for them.',
    motif: ArtMotif.peaks,
    hue: 24,
    trending: true,
    addedAt: DateTime(2026, 12, 5),
    qualities: [_q('480p', '510 MB'), _q('720p', '1.4 GB')],
  ),
  Movie(
    id: 'm4',
    title: 'Vana Kaavalan',
    titleTamil: 'வனக் காவலன்',
    releaseDate: DateTime(2024, 5, 3),
    language: 'Tamil',
    rating: 7.6,
    genres: const ['Adventure', 'Action'],
    overview: 'The last guard of a closed forest range has one week to prove the elephants never left. '
        'Someone powerful needs him to fail.',
    motif: ArtMotif.forest,
    hue: 140,
    addedAt: DateTime(2026, 12, 1),
    qualities: [_q('720p', '1.1 GB'), _q('1080p', '2.2 GB')],
  ),
  Movie(
    id: 'm5',
    title: 'Last Highway',
    releaseDate: DateTime(2025, 3, 28),
    language: 'English',
    rating: 7.2,
    genres: const ['Thriller'],
    overview: 'Two strangers share a truck across an empty desert road. '
        'Only one of them knows what is in the back.',
    motif: ArtMotif.road,
    hue: 12,
    trending: true,
    addedAt: DateTime(2026, 11, 24),
    qualities: [_q('480p', '420 MB', 'English'), _q('1080p', '2.1 GB', 'Dual Audio')],
  ),
  Movie(
    id: 'm6',
    title: 'Megha Sandesam',
    releaseDate: DateTime(2024, 12, 13),
    language: 'Telugu',
    rating: 7.8,
    genres: const ['Family', 'Comedy'],
    overview: 'Three brothers inherit a weather station that has never been right once. '
        'Then it predicts something only they can stop.',
    motif: ArtMotif.peaks,
    hue: 212,
    addedAt: DateTime(2026, 11, 18),
    qualities: [_q('480p', '470 MB', 'Dual Audio'), _q('720p', '1.2 GB', 'Dual Audio')],
  ),
  Movie(
    id: 'm7',
    title: 'Theeram',
    releaseDate: DateTime(2023, 9, 1),
    language: 'Malayalam',
    rating: 8.3,
    genres: const ['Drama', 'Mystery'],
    overview: 'A lighthouse keeper logs a ship that sank thirty years ago. '
        'The next night, it answers his signal.',
    motif: ArtMotif.waves,
    hue: 228,
    trending: true,
    addedAt: DateTime(2026, 11, 10),
    qualities: [_q('720p', '1.3 GB', 'Dual Audio'), _q('1080p', '2.5 GB', 'Dual Audio')],
  ),
  Movie(
    id: 'm8',
    title: 'Shehar 24',
    releaseDate: DateTime(2025, 1, 17),
    language: 'Hindi',
    rating: 6.9,
    genres: const ['Action', 'Crime'],
    overview: 'A crime reporter has twenty-four hours to return a story he never published. '
        'Every hour, one more person in it disappears.',
    motif: ArtMotif.city,
    hue: 340,
    addedAt: DateTime(2026, 11, 2),
    qualities: [_q('480p', '460 MB', 'Dual Audio')],
  ),
];
