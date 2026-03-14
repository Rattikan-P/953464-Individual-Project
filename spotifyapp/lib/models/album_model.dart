// models/album_model.dart
import 'package:flutter/material.dart';
// Data model สำหรับ Album และ Track

class TrackModel {
  final int number;
  final String title;
  final String artist;
  final String duration;
  final bool isPlaying;
  final bool isExplicit;
  final int plays;
  final String imageUrl; // thumbnail URL

  const TrackModel({
    required this.number,
    required this.title,
    required this.artist,
    required this.duration,
    this.isPlaying = false,
    this.isExplicit = false,
    required this.plays,
    this.imageUrl = '',
  });
}

class RelatedAlbumModel {
  final String title;
  final String year;
  final String imageUrl;

  const RelatedAlbumModel({
    required this.title,
    required this.year,
    required this.imageUrl,
  });
}

class AlbumModel {
  final String title;
  final String artist;
  final String year;
  final String type;
  final int totalTracks;
  final String totalDuration;
  final String description;
  final List<TrackModel> tracks;
  final List<RelatedAlbumModel> relatedAlbums;
  final String coverUrl;
  final String artistUrl;
  final List<Color> gradientColors; // สีจาก album cover

  const AlbumModel({
    required this.title,
    required this.artist,
    required this.year,
    required this.type,
    required this.totalTracks,
    required this.totalDuration,
    required this.description,
    required this.tracks,
    required this.relatedAlbums,
    this.coverUrl = '',
    this.artistUrl = '',
    this.gradientColors = const [Color(0xFF4A7A5A), Color(0xFF1E3A2A)],
  });
}

// ── Mock Data ──────────────────────────────────────────────────────────────

const mockAlbum = AlbumModel(
  title: 'Armageddon - The 1st Album',
  artist: 'aespa',
  year: '2024',
  type: 'Album',
  totalTracks: 10,
  totalDuration: '30 min 57 sec',
  coverUrl: 'https://i.scdn.co/image/ab67616d0000b273c60843bafc67821cff6df260',
  artistUrl: 'https://pbs.twimg.com/media/GzkPaKDbkAMwARu.jpg',
  gradientColors: [
    Color.fromARGB(102, 17, 114, 51),
    Color(0x99169C46),
    Color(0xDD121212),
  ],
  description:
      'aespa, a combination of "ae", which stands for "Avatar and Experience" and "aspect" '
      'meaning "two-sidedness", symbolizes "meeting of another self and experiencing a new world" and consists '
      'of four real members KARINA, WINTERm GISELLE, and NINGNING along with avatar members of each \n\n'
      'The group debuted in November 2020 with a single "Black Mamba". The song entered the Billboard Global Chart(excluding U.S) at No.100 wothin just 3 days marking the highest ranking of any K-pop artists debut song. It charted across music charts in 95 countries, proving their explosiv popularuty immediately upon debut. \n\n'
      'aespa set monumental records with Black Mamba surpassing 21 million views in the first 24 hours of its release, and became the fastest debut MV to surpass 100 million views in the history of K-pop, setting another new record. In May, aespa released a single "Next Level", which received enthusiastic response immediately upon release. The MV surpassed 50 million views in just 3 days, breaking self-record. It debuted at No. 1 on Korean and international music charts in addition to reaching No. 3 on Billboards World Digital Song Sales chart, scoring another worldwide hit.'
      'Following their hit albums "Girls" and "MY WORLD", asepa released an English single "Better Things".',
  relatedAlbums: [
    RelatedAlbumModel(
      title: 'Rich Man - The 6th Mini Album',
      year: '2025',
      imageUrl:
          'https://i.scdn.co/image/ab67616d0000b273f26e3693011a75c41a1d9697',
    ),
    RelatedAlbumModel(
      title: 'Whiplash - The 5th Mini Album',
      year: '2024',
      imageUrl:
          'https://i.scdn.co/image/ab67616d0000b2736eb604294f8f58c9078f58b1',
    ),
    RelatedAlbumModel(
      title: 'Drama - The 4th Mini Album',
      year: '2023',
      imageUrl:
          'https://i.scdn.co/image/ab67616d0000b273593abd65e61c72196b887d71',
    ),
    RelatedAlbumModel(
      title: 'MY WORLD - The 3rd Mini Album',
      year: '2023',
      imageUrl:
          'https://i.scdn.co/image/ab67616d0000b273cbc3556fdf9cf0203d86657a',
    ),
    RelatedAlbumModel(
      title: 'SYNK : aeXIS LINE - 2025 Special Digital Single',
      year: '2025',
      imageUrl:
          'https://i.scdn.co/image/ab67616d0000b273d31600d1d87b8c8e72f10226',
    ),
    RelatedAlbumModel(
      title: 'Savage - The 1st Mini Album',
      year: '2021',
      imageUrl:
          'https://i.scdn.co/image/ab67616d0000b273d8cc2281fcd4519ca020926b',
    ),
  ],
  tracks: [
    TrackModel(
      number: 1,
      title: 'Supernova',
      imageUrl:
          'https://i.scdn.co/image/ab67616d0000b273b00c1ee2a5fc8dacebc4b446',
      artist: 'aespa',
      duration: '2:58',
      isPlaying: true,
      plays: 1200,
    ),
    TrackModel(
      number: 2,
      title: 'Armageddon',
      artist: 'aespa',
      duration: '3:16',
      plays: 850,
      imageUrl:
          'https://i.scdn.co/image/ab67616d0000b273c60843bafc67821cff6df260',
    ),
    TrackModel(
      number: 3,
      title: 'Set The Tone',
      artist: 'aespa',
      duration: '3:22',
      plays: 2400,
      imageUrl: 'https://i.ytimg.com/vi/8_4Debx0YlQ/maxresdefault.jpg',
    ),
    TrackModel(
      number: 4,
      title: 'Mine',
      artist: 'aespa',
      duration: '3:13',
      plays: 760,
      imageUrl: 'https://i.ytimg.com/vi/SguQN1R1Ojs/maxresdefault.jpg',
    ),
    TrackModel(
      number: 5,
      title: 'Licorice',
      artist: 'aespa',
      duration: '2:38',
      plays: 630,
      imageUrl:
          'https://i.ytimg.com/vi/Xf4RqFYUpAU/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLBbiGum5FRE5aQceId0LYjJsyu7tg',
    ),
    TrackModel(
      number: 6,
      title: 'BAHAMA',
      artist: 'aespa',
      duration: '3:10',
      plays: 540,
      imageUrl: 'https://i.ytimg.com/vi/44NE7bVKAYc/maxresdefault.jpg',
    ),
    TrackModel(
      number: 7,
      title: 'Long Chat (#♥)',
      artist: 'aespa',
      duration: '3:15',
      plays: 720,
      imageUrl:
          'https://i.ytimg.com/vi/YX8lbHrDll0/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLBHY3HhyjIgLyu4Hx39dorNOko5TQ',
    ),
    TrackModel(
      number: 8,
      title: 'Prologue',
      artist: 'aespa',
      duration: '3:14',
      plays: 980,
      imageUrl: 'https://i.ytimg.com/vi/P8Zd56wknlk/sddefault.jpg',
    ),
    TrackModel(
      number: 9,
      title: 'Live My Life',
      artist: 'aespa',
      duration: '2:39',
      plays: 480,
      imageUrl: 'https://i.ytimg.com/vi/arhYgNf1pxo/maxresdefault.jpg',
    ),
    TrackModel(
      number: 10,
      title: 'Melody',
      artist: 'aespa',
      duration: '3:07',
      plays: 1100,
      imageUrl:
          'https://i.ytimg.com/vi/IdxYqQloU4w/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLBE3LlOMHq6-ocLUKuY7fy_UypNww',
    ),
  ],
);
