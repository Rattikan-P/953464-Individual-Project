import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/album_detail_screen.dart';
import 'utils/app_theme.dart';
import 'widgets/mini_player.dart';
import 'widgets/bottom_nav.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const SpotifyApp());
}

class SpotifyApp extends StatelessWidget {
  const SpotifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spotify – Album Detail',
      debugShowCheckedModeBanner: false,
      theme: buildSpotifyTheme(),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _navIndex = 0;
  bool _isPlaying = true;
  bool _isMuted = false;
  int _currentTrackIndex = 0;

  // P'tao Concept: Keyboard - Track navigation callbacks
  void _nextTrack() {
    setState(() {
      _currentTrackIndex++;
    });
    debugPrint('Next track: $_currentTrackIndex');
  }

  void _previousTrack() {
    setState(() {
      if (_currentTrackIndex > 0) _currentTrackIndex--;
    });
    debugPrint('Previous track: $_currentTrackIndex');
  }

  void _toggleMute() {
    setState(() {
      _isMuted = !_isMuted;
    });
    debugPrint('Mute: $_isMuted');
  }

  @override
  Widget build(BuildContext context) {
    // P'tao Concept: LayoutBuilder
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWeb = constraints.maxWidth >= 900;

        if (isWeb) {
          return Scaffold(
            backgroundColor: SpotifyColors.background,
            body: const AlbumDetailScreen(),
            bottomNavigationBar: SizedBox(
              height: 64,
              child: MiniPlayer(
                title: 'Supernova',
                artist: 'aespa',
                isPlaying: _isPlaying,
                isMuted: _isMuted,
                onPlayPause: () => setState(() => _isPlaying = !_isPlaying),
                onNext: _nextTrack,
                onPrevious: _previousTrack,
                onMute: _toggleMute,
                imageUrl:
                    'https://i.scdn.co/image/ab67616d0000b273b00c1ee2a5fc8dacebc4b446',
              ),
            ),
          );
        }

        // P'tao Concept: MediaQuery → ดึง bottom padding (home indicator)
        final bottomPadding = MediaQuery.of(context).padding.bottom;

        return Scaffold(
          backgroundColor: SpotifyColors.background,
          body: const AlbumDetailScreen(),
          // ใช้ bottomNavigationBar ตรงๆ ไม่ครอบ Column
          // P'tao Concept: bottomNavigationBar
          bottomNavigationBar: SizedBox(
            // กำหนด height ตายตัว = MiniPlayer(64) + BottomNav(56) + bottomPadding
            height: 64 + 58 + bottomPadding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MiniPlayer(
                  title: 'Supernova',
                  artist: 'aespa',
                  isPlaying: _isPlaying,
                  isMuted: _isMuted,
                  onPlayPause: () => setState(() => _isPlaying = !_isPlaying),
                  onNext: _nextTrack,
                  onPrevious: _previousTrack,
                  onMute: _toggleMute,
                  imageUrl:
                      'https://i.scdn.co/image/ab67616d0000b273b00c1ee2a5fc8dacebc4b446',
                ),
                SpotifyBottomNav(
                  currentIndex: _navIndex,
                  onTap: (i) => setState(() => _navIndex = i),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
