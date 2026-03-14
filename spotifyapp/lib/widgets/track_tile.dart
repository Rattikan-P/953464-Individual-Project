// widgets/track_tile.dart
// P'tao Concept: Custom Widget, GestureDetector, MouseRegion, Hover

import 'package:flutter/material.dart';
import '../models/album_model.dart';
import 'network_image_widget.dart';
import '../utils/app_theme.dart';

class TrackTile extends StatefulWidget {
  final TrackModel track;
  final VoidCallback onTap;
  final VoidCallback onMore;

  const TrackTile({
    super.key,
    required this.track,
    required this.onTap,
    required this.onMore,
  });

  @override
  State<TrackTile> createState() => _TrackTileState();
}

class _TrackTileState extends State<TrackTile> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final isPlaying = widget.track.isPlaying;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          // P'tao Concept: Hover - change background color on hover
          color: isPlaying
              ? SpotifyColors.primary.withValues(alpha: 0.07)
              : _isHovering
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.transparent,
          child: Row(
            children: [
              // ── Thumbnail image (รูปจริง) ──────────────────────────────
              NetImage(
                url: widget.track.imageUrl,
                width: 48,
                height: 48,
                borderRadius: BorderRadius.circular(4),
                fallbackColors: _gradientColors(widget.track.number),
              ),
              const SizedBox(width: 12),

              // ── Song info ────────────────────────────────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        // Equalizer icon for playing
                        if (isPlaying) ...[
                          _buildEqualizer(),
                          const SizedBox(width: 6),
                        ],
                        Flexible(
                          child: Text(
                            widget.track.title,
                            style: TextStyle(
                              color: isPlaying
                                  ? SpotifyColors.primary
                                  : SpotifyColors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (widget.track.isExplicit) ...[
                          const SizedBox(width: 6),
                          _buildExplicitBadge(),
                        ],
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      widget.track.artist,
                      style: SpotifyText.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // ── Duration + more ─────────────────────────────────────────
              Text(widget.track.duration, style: SpotifyText.bodySmall),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: widget.onMore,
                child: const Icon(
                  Icons.more_vert,
                  color: SpotifyColors.textMuted,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Gradient colors ต่างกันแต่ละเพลง
  List<Color> _gradientColors(int number) {
    final palettes = [
      [const Color(0xFF1DB954), const Color(0xFF0A4A22)],
      [const Color(0xFF7C4DFF), const Color(0xFF311B8E)],
      [const Color(0xFFE91E63), const Color(0xFF7B0033)],
      [const Color(0xFF2196F3), const Color(0xFF0D47A1)],
      [const Color(0xFFFF9800), const Color(0xFF7B3A00)],
      [const Color(0xFF00BCD4), const Color(0xFF006064)],
      [const Color(0xFF9C27B0), const Color(0xFF4A148C)],
      [const Color(0xFF4CAF50), const Color(0xFF1B5E20)],
    ];
    return palettes[(number - 1) % palettes.length].map((c) => c).toList();
  }

  Widget _buildEqualizer() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _bar(8),
        const SizedBox(width: 2),
        _bar(14),
        const SizedBox(width: 2),
        _bar(6),
      ],
    );
  }

  Widget _bar(double height) => Container(
    width: 3,
    height: height,
    decoration: BoxDecoration(
      color: SpotifyColors.primary,
      borderRadius: BorderRadius.circular(2),
    ),
  );

  Widget _buildExplicitBadge() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
    decoration: BoxDecoration(
      color: SpotifyColors.textMuted.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(3),
    ),
    child: const Text(
      'E',
      style: TextStyle(
        color: SpotifyColors.textMuted,
        fontSize: 10,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}
