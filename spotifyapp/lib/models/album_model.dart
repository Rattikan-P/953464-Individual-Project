// models/album_model.dart
// Data model สำหรับ Album และ Track

class TrackModel {
  final int number;
  final String title;
  final String artist;
  final String duration;
  final bool isPlaying;
  final bool isExplicit;
  final int plays; // in millions

  const TrackModel({
    required this.number,
    required this.title,
    required this.artist,
    required this.duration,
    this.isPlaying = false,
    this.isExplicit = false,
    required this.plays,
  });
}

class AlbumModel {
  final String title;
  final String artist;
  final String year;
  final String type; // Album / Single / EP
  final int totalTracks;
  final String totalDuration;
  final String description;
  final List<TrackModel> tracks;
  final List<String> relatedArtists;

  const AlbumModel({
    required this.title,
    required this.artist,
    required this.year,
    required this.type,
    required this.totalTracks,
    required this.totalDuration,
    required this.description,
    required this.tracks,
    required this.relatedArtists,
  });
}

// ── Mock Data ──────────────────────────────────────────────────────────────

const mockAlbum = AlbumModel(
  title: 'Midnight',
  artist: 'Taylor Swift',
  year: '2022',
  type: 'Album',
  totalTracks: 13,
  totalDuration: '44 min 9 sec',
  description:
      'Midnights is the tenth studio album by American singer-songwriter Taylor Swift. '
      'Released on October 21, 2022, through Republic Records, it explores themes of '
      'insomnia, self-reflection, and late-night thoughts. The album debuted at number one '
      'on the Billboard 200, breaking multiple streaming records.',
  relatedArtists: [
    'Olivia Rodrigo',
    'Billie Eilish',
    'Lana Del Rey',
    'Gracie Abrams',
    'Sabrina Carpenter',
  ],
  tracks: [
    TrackModel(
      number: 1,
      title: 'Lavender Haze',
      artist: 'Taylor Swift',
      duration: '3:22',
      isPlaying: true,
      plays: 1200,
    ),
    TrackModel(
      number: 2,
      title: 'Maroon',
      artist: 'Taylor Swift',
      duration: '3:38',
      plays: 850,
    ),
    TrackModel(
      number: 3,
      title: 'Anti-Hero',
      artist: 'Taylor Swift',
      duration: '3:20',
      isExplicit: true,
      plays: 2400,
    ),
    TrackModel(
      number: 4,
      title: 'Snow on the Beach',
      artist: 'Taylor Swift ft. Lana Del Rey',
      duration: '4:16',
      plays: 760,
    ),
    TrackModel(
      number: 5,
      title: 'Midnight Rain',
      artist: 'Taylor Swift',
      duration: '2:54',
      plays: 630,
    ),
    TrackModel(
      number: 6,
      title: 'Question...?',
      artist: 'Taylor Swift',
      duration: '3:44',
      isExplicit: true,
      plays: 540,
    ),
    TrackModel(
      number: 7,
      title: 'Vigilante Shit',
      artist: 'Taylor Swift',
      duration: '2:44',
      isExplicit: true,
      plays: 720,
    ),
    TrackModel(
      number: 8,
      title: 'Bejeweled',
      artist: 'Taylor Swift',
      duration: '3:14',
      plays: 980,
    ),
    TrackModel(
      number: 9,
      title: 'Labyrinth',
      artist: 'Taylor Swift',
      duration: '4:09',
      plays: 480,
    ),
    TrackModel(
      number: 10,
      title: 'Karma',
      artist: 'Taylor Swift',
      duration: '3:29',
      isExplicit: true,
      plays: 1100,
    ),
    TrackModel(
      number: 11,
      title: "Sweet Nothing",
      artist: 'Taylor Swift',
      duration: '3:09',
      plays: 590,
    ),
    TrackModel(
      number: 12,
      title: 'Mastermind',
      artist: 'Taylor Swift',
      duration: '3:11',
      plays: 670,
    ),
    TrackModel(
      number: 13,
      title: 'The Great War',
      artist: 'Taylor Swift',
      duration: '3:50',
      plays: 430,
    ),
  ],
);