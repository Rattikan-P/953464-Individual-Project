// screens/album_detail_screen.dart
// ── Album Detail Screen ────────────────────────────────────────────────────
// P'tao Concepts covered:
//   ✅ LayoutBuilder    → เปลี่ยน layout ตาม parent constraints
//   ✅ MediaQuery       → ดึง screen size / orientation / padding
//   ✅ SafeArea         → ป้องกัน notch / system bars
//   ✅ TabBar + TabBarView → แบ่ง content เป็น tab
//   ✅ TextField        → search input พร้อม controller
//   ✅ ListView.builder → render list อย่าง efficient
//   ✅ GridView.builder → related artists grid
//   ✅ Responsive       → Mobile / Tablet / Web layout

import 'package:flutter/material.dart';
import '../models/album_model.dart';
import '../utils/app_theme.dart';
import '../widgets/album_header.dart';
import '../widgets/track_tile.dart';
import '../widgets/network_image_widget.dart';

class AlbumDetailScreen extends StatefulWidget {
  const AlbumDetailScreen({super.key});

  @override
  State<AlbumDetailScreen> createState() => _AlbumDetailScreenState();
}

class _AlbumDetailScreenState extends State<AlbumDetailScreen>
    with SingleTickerProviderStateMixin {

  bool _isPlaying = true;
  final AlbumModel _album = mockAlbum;

  @override
  Widget build(BuildContext context) {
    // P'tao Concept: LayoutBuilder → รู้ max width ของ parent
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWeb = constraints.maxWidth >= 900;
        final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 900;

        if (isWeb) return _buildWebLayout(context);
        if (isTablet) return _buildTabletLayout(context);
        return _buildMobileLayout(context);
      },
    );
  }

  // ════════════════════════════════════════════════════════════════════════
  // MOBILE LAYOUT  (< 600px)
  // ════════════════════════════════════════════════════════════════════════
  Widget _buildMobileLayout(BuildContext context) {
    return Scaffold(
      backgroundColor: SpotifyColors.background,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(
            child: AlbumHeader(
              title: _album.title,
              artist: _album.artist,
              year: _album.year,
              type: _album.type,
              totalTracks: '${_album.totalTracks}',
              totalDuration: _album.totalDuration,
              onShuffle: () {},
              onPlay: () => setState(() => _isPlaying = !_isPlaying),
              onArtistTap: () => _showAboutArtistOverlay(context),
              gradientColors: _album.gradientColors,
              coverUrl: _album.coverUrl,
            ),
          ),
        ],
        body: _buildSongsPage(),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════════════
  // TABLET LAYOUT  (600px – 899px)
  // ════════════════════════════════════════════════════════════════════════
  Widget _buildTabletLayout(BuildContext context) {
    return Scaffold(
      backgroundColor: SpotifyColors.background,
      body: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverToBoxAdapter(
            child: AlbumHeader(
              title: _album.title,
              artist: _album.artist,
              year: _album.year,
              type: _album.type,
              totalTracks: '${_album.totalTracks}',
              totalDuration: _album.totalDuration,
              onShuffle: () {},
              onPlay: () => setState(() => _isPlaying = !_isPlaying),
              onArtistTap: () => _showAboutArtistOverlay(context),
              showSearchBar: true,
              gradientColors: _album.gradientColors,
              coverUrl: _album.coverUrl,
            ),
          ),
        ],
        body: _buildSongsPage(),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════════════
  // WEB LAYOUT  (≥ 900px)
  // Layout: Sidebar | AlbumPanel | TrackList+TabBar | RightPanel
  // ════════════════════════════════════════════════════════════════════════
  Widget _buildWebLayout(BuildContext context) {
    // P'tao Concept: MediaQuery
    final screenWidth = MediaQuery.of(context).size.width;
    final showRightPanel = screenWidth >= 1100;

    return Scaffold(
      backgroundColor: SpotifyColors.background,
      body: SafeArea(
        child: Row(
          children: [
            // ── 1. Left Sidebar ──────────────────────────────────────
            _buildWebSidebar(),

            // ── 2. Main area ─────────────────────────────────────────
            Expanded(
              child: Column(
                children: [
                  _buildWebTopBar(context),
                  // Banner + Right panel อยู่ระดับเดียวกัน
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Left: Banner + TabBar + content ───────────
                        Expanded(
                          child: Column(
                            children: [
                              // Banner
                              _buildWebBanner(context),
                              const Divider(height: 1, color: SpotifyColors.divider),
                              Expanded(
                                child: _buildSongsPage(),
                              ),
                            ],
                          ),
                        ),
                        // ── Right panel (≥ 1100px) — สูงเท่า main area ─
                        if (showRightPanel) ...[
                          const VerticalDivider(
                              width: 1, color: SpotifyColors.divider),
                          SizedBox(
                            width: 280,
                            child: _buildRightPanel(context),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Right panel: track detail + credits + next in queue ──────────────────
  Widget _buildRightPanel(BuildContext context) {
    final track = _album.tracks.firstWhere(
      (t) => t.isPlaying,
      orElse: () => _album.tracks.first,
    );

    return Container(
      color: SpotifyColors.surface,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header bar ───────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Row(
                children: [
                  const Icon(Icons.queue_music,
                      color: SpotifyColors.textSecondary, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(_album.title,
                        style: SpotifyText.bodyMedium.copyWith(
                            color: SpotifyColors.textPrimary,
                            fontWeight: FontWeight.w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.more_horiz,
                      color: SpotifyColors.textSecondary, size: 20),
                  const SizedBox(width: 8),
                  const Icon(Icons.open_in_full,
                      color: SpotifyColors.textSecondary, size: 16),
                ],
              ),
            ),
            const Divider(height: 1, color: SpotifyColors.divider),

            // ── Album art large ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: NetImage(
                  url: _album.coverUrl,
                  width: double.infinity,
                  height: 248,
                ),
              ),
            ),

            // ── Track name + actions ─────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(track.title,
                            style: SpotifyText.titleMedium
                                .copyWith(fontSize: 18)),
                        const SizedBox(height: 4),
                        Text(_album.artist,
                            style: SpotifyText.bodySmall),
                      ],
                    ),
                  ),
                  const Icon(Icons.ios_share_outlined,
                      color: SpotifyColors.textSecondary, size: 20),
                  const SizedBox(width: 12),
                  const Icon(Icons.check_circle,
                      color: SpotifyColors.primary, size: 22),
                ],
              ),
            ),
            const Divider(height: 1, color: SpotifyColors.divider),

            // ── About the artist ────────────────────────────────────
            GestureDetector(
              onTap: () => _showAboutArtistOverlay(context),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: NetImage(
                        url: _album.artistUrl,
                        width: double.infinity,
                        height: 130,
                        borderRadius: BorderRadius.circular(8),
                        fallbackColors: const [Color(0xFF4A3060), Color(0xFF1a1a2e)],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 24, left: 24,
                    child: Text('About the artist',
                        style: SpotifyText.titleMedium
                            .copyWith(fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ),

            // ── Artist info ──────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_album.artist,
                      style: SpotifyText.titleMedium),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: const Text('9,744,545 monthly listeners',
                            style: SpotifyText.bodySmall),
                      ),
                      const SizedBox(width: 8),
                      // Follow / Unfollow button
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          border: Border.all(color: SpotifyColors.textSecondary),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text('Following',
                            style: TextStyle(
                                color: SpotifyColors.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(_album.description,
                      style: SpotifyText.bodySmall.copyWith(height: 1.6),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            const Divider(height: 1, color: SpotifyColors.divider),

            // ── Credits ──────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  Text('Credits',
                      style: SpotifyText.titleMedium),
                  const Spacer(),
                  Text('Show all',
                      style: SpotifyText.bodySmall.copyWith(
                          color: SpotifyColors.textPrimary,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            _creditRow(_album.artist, 'Main Artist', showFollow: true),
            _creditRow('PhD', 'Arranger • Producer'),
            _creditRow('Daniel Davidsen', 'Composer'),
            const SizedBox(height: 8),
            const Divider(height: 1, color: SpotifyColors.divider),

            // ── Next in queue ────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: Row(
                children: [
                  Text('Next in queue',
                      style: SpotifyText.titleMedium),
                  const Spacer(),
                  Text('Open queue',
                      style: SpotifyText.bodySmall.copyWith(
                          color: SpotifyColors.textPrimary,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            // Next tracks preview
            ..._album.tracks
                .skip(1)
                .take(3)
                .map((t) => _queueItem(t))
                ,
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _creditRow(String name, String role,
      {bool showFollow = false}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: SpotifyText.bodyMedium
                        .copyWith(color: SpotifyColors.textPrimary,
                            fontWeight: FontWeight.w600)),
                Text(role, style: SpotifyText.bodySmall),
              ],
            ),
          ),
          if (showFollow)
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                border: Border.all(
                    color: SpotifyColors.textSecondary),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('Unfollow',
                  style: TextStyle(
                      color: SpotifyColors.textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
            ),
        ],
      ),
    );
  }

  Widget _queueItem(TrackModel track) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: NetImage(
              url: track.imageUrl,
              width: 40,
              height: 40,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(track.title,
                    style: SpotifyText.bodyMedium.copyWith(
                        color: SpotifyColors.textPrimary,
                        fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                Text(_album.artist,
                    style: SpotifyText.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }


  // ── Web Banner: album art + info + controls (แบบ Spotify จริง) ───────────
  Widget _buildWebBanner(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: _album.gradientColors,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Album art thumbnail
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: NetImage(
                  url: _album.coverUrl,
                  width: 180,
                  height: 180,
                ),
              ),
              const SizedBox(width: 20),
              // Album info + controls
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(_album.type.toUpperCase(),
                        style: SpotifyText.bodySmall.copyWith(
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                            color: Colors.white)),
                    const SizedBox(height: 4),
                    Text(_album.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                        )),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          width: 20, height: 20,
                          decoration: const BoxDecoration(
                            color: Color(0xFF1DB954),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(_album.artist,
                            style: SpotifyText.bodyMedium.copyWith(
                                color: Colors.white, fontWeight: FontWeight.w700)),
                        const SizedBox(width: 6),
                        Text(
                          '• ${_album.year} • ${_album.totalTracks} songs, ${_album.totalDuration}',
                          style: SpotifyText.bodySmall.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Controls row
                    _buildWebControlsRow(),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Web Search + Sort row ───────────────────────────────────────────────────────
  Widget _buildWebSearchSortRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.white30),
            ),
            child: const Row(
              children: [
                SizedBox(width: 10),
                Icon(Icons.search, color: Colors.white60, size: 18),
                SizedBox(width: 8),
                Text('Find on this page',
                    style: TextStyle(color: Colors.white60, fontSize: 13)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.black26,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.white30),
          ),
          child: const Center(
            child: Text('Sort',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    );
  }

  // ── Web Controls row ───────────────────────────────────────────────────────────
  Widget _buildWebControlsRow() {
    return Row(
      children: [
        // Mini album thumbnail
        Container(
          width: 32, height: 32,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            gradient: const LinearGradient(
                colors: [Color(0xFF9B59B6), Color(0xFF1a1a2e)]),
          ),
          child:
              const Icon(Icons.music_note, color: Colors.white54, size: 16),
        ),
        const SizedBox(width: 12),
        const Icon(Icons.check_circle,
            color: SpotifyColors.primary, size: 26),
        const SizedBox(width: 12),
        const Icon(Icons.arrow_circle_down_outlined,
            color: SpotifyColors.textSecondary, size: 24),
        const SizedBox(width: 12),
        const Icon(Icons.more_horiz,
            color: SpotifyColors.textSecondary, size: 24),
        const Spacer(),
        GestureDetector(
          onTap: () {},
          child: const Icon(Icons.shuffle,
              color: SpotifyColors.primary, size: 24),
        ),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: () => setState(() => _isPlaying = !_isPlaying),
          child: Container(
            width: 52, height: 52,
            decoration: BoxDecoration(
              color: SpotifyColors.primary,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: SpotifyColors.primary.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4)),
              ],
            ),
            child: Icon(
              _isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.black,
              size: 28,
            ),
          ),
        ),
      ],
    );
  }

  // ── Web sidebar navigation ────────────────────────────────────────────────
  Widget _buildWebSidebar() {
    return Container(
      width: 220,
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.asset(
                    'assets/images/spotify logo.png',
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 8),
                Text('Spotify',
                    style: SpotifyText.titleLarge.copyWith(fontSize: 20)),
              ],
            ),
          ),
          _sidebarItem(Icons.home_filled, 'Home', true),
          _sidebarItem(Icons.search, 'Search', false),
          _sidebarItem(Icons.library_music, 'Your Library', false),
          const Divider(color: SpotifyColors.divider, height: 24),
          _sidebarItem(Icons.add_box_outlined, 'Create Playlist', false),
          _sidebarItem(Icons.favorite, 'Liked Songs', false),
          const Divider(color: SpotifyColors.divider, height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('PLAYLISTS', style: SpotifyText.bodySmall.copyWith(
              letterSpacing: 1.2, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 8),
          ..._buildPlaylistItems(),
        ],
      ),
    );
  }

  List<Widget> _buildPlaylistItems() => [
    'Chill Vibes', 'Late Night Drive', 'Study Mode', 'Workout Mix'
  ].map((name) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
    child: Text(name, style: SpotifyText.bodySmall.copyWith(fontSize: 13)),
  )).toList();

  Widget _sidebarItem(IconData icon, String label, bool active) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: active ? SpotifyColors.surfaceHigh : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Icon(icon,
            color: active ? SpotifyColors.textPrimary : SpotifyColors.textMuted,
            size: 22),
          const SizedBox(width: 14),
          Text(label,
            style: SpotifyText.bodyMedium.copyWith(
              color: active ? SpotifyColors.textPrimary : SpotifyColors.textMuted,
              fontWeight: active ? FontWeight.w700 : FontWeight.w400,
              fontSize: 14,
            )),
        ],
      ),
    ),
  );

  // ── Web top bar ───────────────────────────────────────────────────────────
  Widget _buildWebTopBar(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: SpotifyColors.background,
        border: Border(bottom: BorderSide(color: SpotifyColors.divider, width: 0.5)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {},
            child: _navArrow(Icons.arrow_back_ios),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {},
            child: _navArrow(Icons.arrow_forward_ios),
          ),
          const Spacer(),
          // P'tao Concept: เมื่อหน้าจอกว้าง ใส่ search bar ใน top bar
          SizedBox(
            width: 280,
            child: Container(
              height: 38,
              decoration: BoxDecoration(
                color: SpotifyColors.surfaceCard,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  SizedBox(width: 12),
                  Icon(Icons.search, color: SpotifyColors.textSecondary, size: 18),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      style: TextStyle(color: SpotifyColors.textPrimary, fontSize: 13),
                      decoration: InputDecoration(
                        hintText: 'What do you want to play?',
                        hintStyle: TextStyle(color: SpotifyColors.textMuted, fontSize: 13),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          // User avatar
          Container(
            width: 34, height: 34,
            decoration: const BoxDecoration(
              color: SpotifyColors.surfaceHigh,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: SpotifyColors.textSecondary, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _navArrow(IconData icon) => Container(
    width: 32, height: 32,
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(0.5),
      shape: BoxShape.circle,
    ),
    child: Icon(icon, color: SpotifyColors.textPrimary, size: 14),
  );

  // ════════════════════════════════════════════════════════════════════════
  // TAB CONTENT BUILDERS
  // ════════════════════════════════════════════════════════════════════════

  // ── Main Page: Songs + Copyright + More by aespa ────────────────────────────
  Widget _buildSongsPage() {
    return CustomScrollView(
      slivers: [
        // Songs list
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final track = _album.tracks[index];
              return TrackTile(
                track: track,
                onTap: () => setState(() {}),
                onMore: () => _showTrackOptions(context, track),
              );
            },
            childCount: _album.tracks.length,
          ),
        ),

        // Copyright section
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Album Info', style: SpotifyText.titleMedium),
                const SizedBox(height: 12),
                _infoRow('Released', _album.year),
                _infoRow('Label', 'SM Entertainment'),
                _infoRow('Copyright', '℗ 2024 SM Entertainment'),
                _infoRow('Tracks', '${_album.totalTracks}'),
                _infoRow('Total duration', _album.totalDuration),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),

        // More by aespa section
        SliverToBoxAdapter(
          child: _buildMoreByArtistSection(),
        ),
      ],
    );
  }

  // ── More by aespa section ────────────────────────────────────────────────────
  Widget _buildMoreByArtistSection() {
    // กำหนดจำนวนอัลบั้มตามขนาดหน้าจอ
    final displayCount = MediaQuery.of(context).size.width >= 900
        ? 6  // Web
        : (MediaQuery.of(context).size.width >= 600
            ? 5  // Tablet
            : 3); // Mobile

    final albumsToShow = _album.relatedAlbums.take(displayCount).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('More by aespa', style: SpotifyText.titleMedium),
              const Spacer(),
              Text('See discography',
                  style: SpotifyText.bodySmall.copyWith(
                    color: SpotifyColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  )),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              for (int i = 0; i < albumsToShow.length; i++) ...[
                _buildAlbumCardHorizontal(albumsToShow[i]),
                if (i < albumsToShow.length - 1) const SizedBox(width: 12),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAlbumCardHorizontal(RelatedAlbumModel album) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1.0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: NetImage(
                url: album.imageUrl,
                width: double.infinity,
                height: double.infinity,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            album.title,
            style: SpotifyText.bodyMedium.copyWith(
              color: SpotifyColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            album.year,
            style: SpotifyText.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ── About Artist Overlay ──────────────────────────────────────────────────────
  void _showAboutArtistOverlay(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: SpotifyColors.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: _buildAboutArtistContent(),
      ),
    );
  }

  Widget _buildAboutArtistContent() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.70,
      constraints: const BoxConstraints(maxHeight: 600),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header with close button
          Row(
            children: [
              Text('About the artist',
                  style: SpotifyText.titleMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  )),
              const Spacer(),
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: SpotifyColors.surfaceCard,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close,
                      color: Colors.white,
                      size: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Artist image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: NetImage(
                      url: _album.artistUrl,
                      width: double.infinity,
                      height: 180,
                      borderRadius: BorderRadius.circular(12),
                      fallbackColors: const [Color(0xFF4A3060), Color(0xFF1a1a2e)],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Monthly listeners
                  Text(_album.artist,
                      style: SpotifyText.titleLarge.copyWith(
                        fontSize: 24,
                        color: Colors.white,
                      )),
                  const SizedBox(height: 4),
                  Text('9,744,545 monthly listeners',
                      style: SpotifyText.bodyMedium.copyWith(color: Colors.white70)),
                  const SizedBox(height: 12),

                  // Description
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2D1B5A), Color(0xFF1A0F3A)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _album.description,
                      style: SpotifyText.bodyMedium.copyWith(
                        color: Colors.white,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Album Info
                  Text('Album Info',
                      style: SpotifyText.titleMedium.copyWith(color: Colors.white)),
                  const SizedBox(height: 8),
                  _infoRow('Released', _album.year),
                  _infoRow('Label', 'SM Entertainment'),
                  _infoRow('Copyright', '℗ 2024 SM Entertainment'),
                  _infoRow('Tracks', '${_album.totalTracks}'),
                  _infoRow('Total duration', _album.totalDuration),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── About Artist Page (เมื่อกดปุ่ม About the artist) ────────────────────────
  Widget _buildAboutTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Row(
              children: [
                const Icon(Icons.arrow_back, color: SpotifyColors.textSecondary),
                const SizedBox(width: 8),
                Text('Back to album', style: SpotifyText.bodyMedium.copyWith(
                  color: SpotifyColors.textPrimary,
                  fontWeight: FontWeight.w600,
                )),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Monthly listeners card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2D1B5A), Color(0xFF1A0F3A)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${_album.artist}',
                    style: SpotifyText.titleLarge.copyWith(fontSize: 22)),
                const SizedBox(height: 4),
                const Text('9,744,545 monthly listeners',
                    style: SpotifyText.bodyMedium),
                const SizedBox(height: 16),
                Text(
                  _album.description,
                  style: SpotifyText.bodyMedium.copyWith(height: 1.7),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('Album Info', style: SpotifyText.titleMedium),
          const SizedBox(height: 12),
          _infoRow('Released', _album.year),
          _infoRow('Label', 'SM Entertainment'),
          _infoRow('Copyright', '℗ 2024 SM Entertainment'),
          _infoRow('Tracks', '${_album.totalTracks}'),
          _infoRow('Total duration', _album.totalDuration),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(label,
              style: SpotifyText.bodyMedium.copyWith(color: Colors.white70)),
        ),
        Expanded(
          child: Text(value,
              style: SpotifyText.bodyMedium.copyWith(color: Colors.white)),
        ),
      ],
    ),
  );

  // ── Tab 3: More by aespa ────────────────────────────────────────────────────
  Widget _buildMoreByArtistTab({required int crossAxisCount}) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('More by aespa', style: SpotifyText.titleMedium),
          const SizedBox(height: 16),
          // P'tao Concept: GridView.builder → flexible grid layout
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: _album.relatedAlbums.length,
            itemBuilder: (context, index) {
              return _buildAlbumCard(_album.relatedAlbums[index], index);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAlbumCard(RelatedAlbumModel album, int index) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: SpotifyColors.surfaceCard,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                child: NetImage(
                  url: album.imageUrl,
                  width: double.infinity,
                  height: double.infinity,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    album.title,
                    style: SpotifyText.bodyMedium.copyWith(
                      color: SpotifyColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    album.year,
                    style: SpotifyText.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Bottom sheet: track options ───────────────────────────────────────────
  void _showTrackOptions(BuildContext context, TrackModel track) {
    showModalBottomSheet(
      context: context,
      backgroundColor: SpotifyColors.surfaceHigh,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36, height: 4,
                decoration: BoxDecoration(
                  color: SpotifyColors.textMuted,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.favorite_border, color: SpotifyColors.textSecondary),
                title: Text('Like', style: SpotifyText.bodyMedium.copyWith(color: SpotifyColors.textPrimary)),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.playlist_add, color: SpotifyColors.textSecondary),
                title: Text('Add to playlist', style: SpotifyText.bodyMedium.copyWith(color: SpotifyColors.textPrimary)),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.share_outlined, color: SpotifyColors.textSecondary),
                title: Text('Share', style: SpotifyText.bodyMedium.copyWith(color: SpotifyColors.textPrimary)),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Sticky Tab Bar Delegate ────────────────────────────────────────────────
// P'tao Concept: SliverPersistentHeaderDelegate → ทำให้ TabBar ติดบน scroll
class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  const _StickyTabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: SpotifyColors.background,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(covariant _StickyTabBarDelegate oldDelegate) => false;
}