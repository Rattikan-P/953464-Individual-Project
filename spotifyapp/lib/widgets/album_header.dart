// widgets/album_header.dart
// P'tao Concept: LayoutBuilder, MediaQuery, SafeArea

import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class AlbumHeader extends StatelessWidget {
  final String title;
  final String artist;
  final String year;
  final String type;
  final String totalTracks;
  final String totalDuration;
  final VoidCallback onShuffle;
  final VoidCallback onPlay;
  // showSearchBar: true = mobile/tablet, false = web
  final bool showSearchBar;

  const AlbumHeader({
    super.key,
    required this.title,
    required this.artist,
    required this.year,
    required this.type,
    required this.totalTracks,
    required this.totalDuration,
    required this.onShuffle,
    required this.onPlay,
    this.showSearchBar = true,
  });

  @override
  Widget build(BuildContext context) {
    // P'tao Concept: LayoutBuilder
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;
        // P'tao Concept: MediaQuery
        final screenWidth = MediaQuery.of(context).size.width;
        final imageSize = isWide ? 200.0 : screenWidth * 0.72;

        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF4A7A5A),
                Color(0xFF1E3A2A),
                SpotifyColors.background,
              ],
              stops: [0.0, 0.55, 1.0],
            ),
          ),
          // P'tao Concept: SafeArea
          child: SafeArea(
            bottom: false,
            child: isWide
                ? _buildWideLayout(context, imageSize)
                : _buildNarrowLayout(context, imageSize),
          ),
        );
      },
    );
  }

  // ── Mobile layout ──────────────────────────────────────────────────────────
  Widget _buildNarrowLayout(BuildContext context, double imageSize) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: _buildAppBar(context),
        ),
        // Search + Sort bar — mobile/tablet เท่านั้น, web ไม่มี
        if (showSearchBar)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: _buildSearchSortRow(),
          ),
        const SizedBox(height: 16),
        Center(child: _buildAlbumArt(imageSize)),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: _buildAlbumInfo(),
        ),
        const SizedBox(height: 16),
        Padding(
          // horizontal: 16 ให้สอดคล้องกับ info
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: _buildControlsRow(),
        ),
      ],
    );
  }

  // ── Tablet/Web layout ──────────────────────────────────────────────────────
  Widget _buildWideLayout(BuildContext context, double imageSize) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAppBar(context),
          const SizedBox(height: 32),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildAlbumArt(imageSize),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(type,
                        style: SpotifyText.bodySmall
                            .copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    _buildAlbumInfo(),
                    const SizedBox(height: 24),
                    _buildControlsRow(),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }



  // ── Search + Sort row (mobile/tablet only) ────────────────────────────────
  Widget _buildSearchSortRow() {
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

  // ── Back button ────────────────────────────────────────────────────────────
  Widget _buildAppBar(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).maybePop(),
      child: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
    );
  }

  // ── Album art ──────────────────────────────────────────────────────────────
  Widget _buildAlbumArt(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 30,
              offset: const Offset(0, 12)),
        ],
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF9B59B6), Color(0xFF2C3E50), Color(0xFF1a1a2e)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
              top: size * 0.1,
              left: size * 0.1,
              child: _circle(size * 0.28, const Color(0x33FFFFFF))),
          Positioned(
              bottom: size * 0.1,
              right: size * 0.1,
              child: _circle(size * 0.18, const Color(0x22FFFFFF))),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.music_note, color: Colors.white70, size: size * 0.22),
                const SizedBox(height: 4),
                Text('MIDNIGHT',
                    style: TextStyle(
                        color: Colors.white70,
                        fontSize: size * 0.07,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 3)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _circle(double size, Color color) => Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle));

  // ── Album info ─────────────────────────────────────────────────────────────
  Widget _buildAlbumInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: SpotifyText.displayMedium),
        const SizedBox(height: 8),
        Row(
          children: [
            _circle(20, const Color(0xFF7C4DFF)),
            const SizedBox(width: 8),
            // Flexible ป้องกัน right overflow ถ้าชื่อยาว
            Flexible(
              child: Text(artist,
                  style: SpotifyText.bodyMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          '🌐  $totalTracks songs  •  $totalDuration',
          style: SpotifyText.bodySmall,
        ),
      ],
    );
  }

  // ── Controls row ───────────────────────────────────────────────────────────
  // mini-thumb | ✅ | ⬇ | ⋯  ──Spacer──  🔀 | ▶
  Widget _buildControlsRow() {
    return Row(
      // mainAxisSize: max เพื่อให้ Spacer ทำงาน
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
        // Spacer ดัน shuffle+play ไปขวา
        const Spacer(),
        GestureDetector(
          onTap: onShuffle,
          child: const Icon(Icons.shuffle,
              color: SpotifyColors.primary, size: 24),
        ),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: onPlay,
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
            child: const Icon(Icons.pause, color: Colors.black, size: 28),
          ),
        ),
      ],
    );
  }
}