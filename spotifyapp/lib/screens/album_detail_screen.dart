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

class AlbumDetailScreen extends StatefulWidget {
  const AlbumDetailScreen({super.key});

  @override
  State<AlbumDetailScreen> createState() => _AlbumDetailScreenState();
}

class _AlbumDetailScreenState extends State<AlbumDetailScreen>
    with SingleTickerProviderStateMixin {

  // P'tao Concept: TabController → ควบคุม TabBar + TabBarView ให้ sync กัน
  late TabController _tabController;

  bool _isPlaying = true;
  final AlbumModel _album = mockAlbum;

  @override
  void initState() {
    super.initState();
    // length: จำนวน tab
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _StickyTabBarDelegate(
              TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Songs'),
                  Tab(text: 'About'),
                  Tab(text: 'Related'),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildSongsTab(),
            _buildAboutTab(),
            _buildRelatedTab(crossAxisCount: 2),
          ],
        ),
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
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _StickyTabBarDelegate(
              TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Songs'),
                  Tab(text: 'About'),
                  Tab(text: 'Related'),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildSongsTab(),
            _buildAboutTab(),
            _buildRelatedTab(crossAxisCount: 3),
          ],
        ),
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
                              // TabBar + songs
                              TabBar(
                                controller: _tabController,
                                isScrollable: false,
                                tabs: const [
                                  Tab(text: 'Songs'),
                                  Tab(text: 'About'),
                                  Tab(text: 'Related'),
                                ],
                              ),
                              const Divider(height: 1, color: SpotifyColors.divider),
                              Expanded(
                                child: TabBarView(
                                  controller: _tabController,
                                  children: [
                                    _buildSongsTab(),
                                    _buildAboutTab(),
                                    _buildRelatedTab(
                                        crossAxisCount:
                                            showRightPanel ? 3 : 4),
                                  ],
                                ),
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
                  Text(_album.title,
                      style: SpotifyText.bodyMedium.copyWith(
                          color: SpotifyColors.textPrimary,
                          fontWeight: FontWeight.w600)),
                  const Spacer(),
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
                child: Container(
                  width: double.infinity,
                  height: 248,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF9B59B6),
                        Color(0xFF2C3E50),
                        Color(0xFF1a1a2e)
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Icon(Icons.music_note,
                        color: Colors.white38, size: 60),
                  ),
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
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 130,
                  margin: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF4A3060), Color(0xFF1a1a2e)],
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

            // ── Artist info ──────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_album.artist,
                      style: SpotifyText.titleMedium),
                  const SizedBox(height: 4),
                  const Text('82,459,231 monthly listeners',
                      style: SpotifyText.bodySmall),
                  const SizedBox(height: 8),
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
            _creditRow(_album.artist, 'Main Artist • Vocals', showFollow: true),
            _creditRow('Taylor Swift', 'Composer'),
            _creditRow('Jack Antonoff', 'Producer'),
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
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: SpotifyColors.surfaceCard,
            ),
            child: const Icon(Icons.music_note,
                color: Colors.white38, size: 20),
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
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3B1F6E), Color(0xFF1A0F3A), Color(0xFF121212)],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Album art thumbnail
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Container(
              width: 120, height: 120,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF9B59B6), Color(0xFF2C3E50), Color(0xFF1a1a2e)],
                ),
              ),
              child: const Icon(Icons.music_note, color: Colors.white38, size: 48),
            ),
          ),
          const SizedBox(width: 20),
          // Album info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(_album.type.toUpperCase(),
                    style: SpotifyText.bodySmall.copyWith(
                        fontWeight: FontWeight.w600, letterSpacing: 0.5)),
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
                        color: Color(0xFF7C4DFF),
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
                      style: SpotifyText.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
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
                const Icon(Icons.music_note, color: SpotifyColors.primary, size: 28),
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

  // ── Tab 1: Songs List ─────────────────────────────────────────────────────
  Widget _buildSongsTab() {
    // P'tao Concept: ListView.builder → render เฉพาะ item ที่มองเห็น (lazy)
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: _album.tracks.length,
      itemBuilder: (context, index) {
        final track = _album.tracks[index];
        return TrackTile(
          track: track,
          onTap: () => setState(() {}),
          onMore: () => _showTrackOptions(context, track),
        );
      },
    );
  }

  // ── Tab 2: About ──────────────────────────────────────────────────────────
  Widget _buildAboutTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                const Text('82,459,231 monthly listeners',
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
          _infoRow('Released', '${_album.year}'),
          _infoRow('Label', 'Republic Records'),
          _infoRow('Copyright', '℗ 2022 Taylor Swift'),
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
          child: Text(label, style: SpotifyText.bodySmall),
        ),
        Expanded(
          child: Text(value, style: SpotifyText.bodyMedium.copyWith(
              color: SpotifyColors.textPrimary)),
        ),
      ],
    ),
  );

  // ── Tab 3: Related Artists ────────────────────────────────────────────────
  Widget _buildRelatedTab({required int crossAxisCount}) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Fans also like', style: SpotifyText.titleMedium),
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
            itemCount: _album.relatedArtists.length,
            itemBuilder: (context, index) {
              return _buildArtistCard(_album.relatedArtists[index], index);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildArtistCard(String name, int index) {
    final colors = [
      [const Color(0xFF1DB954), const Color(0xFF0D5C2A)],
      [const Color(0xFF7C4DFF), const Color(0xFF311B8E)],
      [const Color(0xFFFF6B6B), const Color(0xFF8B0000)],
      [const Color(0xFFFFB347), const Color(0xFF7B4A00)],
      [const Color(0xFF4FC3F7), const Color(0xFF0D47A1)],
    ];
    final c = colors[index % colors.length];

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
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: c,
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.person, color: Colors.white54, size: 40),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: SpotifyText.bodyMedium.copyWith(
                      color: SpotifyColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  const Text('Artist', style: SpotifyText.bodySmall),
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