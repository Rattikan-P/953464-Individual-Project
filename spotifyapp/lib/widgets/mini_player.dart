import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/app_theme.dart';
import 'network_image_widget.dart';

/// P'tao Concept: Keyboard handling
/// Handles keyboard shortcuts for music control:
/// - Space: Play/Pause
/// - Arrow Right: Next track
/// - Arrow Left: Previous track
/// - M: Mute/Unmute
///
/// P'tao Concept: Hover effects
/// Changes icon color/opacity when mouse hovers over controls
///
/// Uses KeyboardListener (modern replacement for RawKeyboardListener)
/// to listen for physical keyboard events.

// Helper widget for hoverable icons
class _HoverableIcon extends StatefulWidget {
  final IconData icon;
  final double size;
  final Color color;
  final VoidCallback? onTap;

  const _HoverableIcon({
    required this.icon,
    required this.size,
    required this.color,
    this.onTap,
  });

  @override
  State<_HoverableIcon> createState() => _HoverableIconState();
}

class _HoverableIconState extends State<_HoverableIcon> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Icon(
          widget.icon,
          color: _isHovering
              ? widget.color.withValues(alpha: 1.0)
              : widget.color.withValues(alpha: 0.7),
          size: widget.size,
        ),
      ),
    );
  }
}

// Helper widget for hoverable play/pause button
class _HoverablePlayButton extends StatefulWidget {
  final bool isPlaying;
  final VoidCallback onTap;

  const _HoverablePlayButton({required this.isPlaying, required this.onTap});

  @override
  State<_HoverablePlayButton> createState() => _HoverablePlayButtonState();
}

class _HoverablePlayButtonState extends State<_HoverablePlayButton> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: SpotifyColors.textPrimary,
            shape: BoxShape.circle,
            boxShadow: _isHovering
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: AnimatedScale(
            scale: _isHovering ? 1.08 : 1.0,
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            child: Icon(
              widget.isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.black,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}

class MiniPlayer extends StatelessWidget {
  final String title;
  final String artist;
  final bool isPlaying;
  final VoidCallback onPlayPause;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final VoidCallback? onMute;
  final bool isMuted;
  final String imageUrl;

  const MiniPlayer({
    super.key,
    required this.title,
    required this.artist,
    required this.isPlaying,
    required this.onPlayPause,
    this.onNext,
    this.onPrevious,
    this.onMute,
    this.isMuted = false,
    this.imageUrl = '',
  });

  @override
  Widget build(BuildContext context) {
    // P'tao Concept: Keyboard - KeyboardListener for shortcuts
    return KeyboardListener(
      focusNode: FocusNode()..requestFocus(),
      onKeyEvent: (KeyEvent event) {
        // Only trigger on key down
        if (event is KeyDownEvent) {
          switch (event.logicalKey) {
            case LogicalKeyboardKey.space:
              onPlayPause();
              break;
            case LogicalKeyboardKey.arrowRight:
              onNext?.call();
              break;
            case LogicalKeyboardKey.arrowLeft:
              onPrevious?.call();
              break;
            case LogicalKeyboardKey.keyM:
              onMute?.call();
              break;
          }
        }
      },
      child: Builder(
        builder: (context) {
          final isWeb = MediaQuery.of(context).size.width >= 900;

          if (isWeb) {
            // Web layout - centered controls
            return SizedBox(
              height: 64,
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF282828),
                  border: Border(
                    top: BorderSide(color: SpotifyColors.divider, width: 0.5),
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    // Left side - Album art + song info
                    Expanded(
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: NetImage(
                              url: imageUrl,
                              width: 44,
                              height: 44,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  title,
                                  style: const TextStyle(
                                    color: SpotifyColors.textPrimary,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  artist,
                                  style: SpotifyText.bodySmall,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(
                            Icons.favorite_border,
                            color: Colors.white,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                    // Center - Play controls + progress
                    Expanded(
                      flex: 2,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const _HoverableIcon(
                                icon: Icons.shuffle,
                                color: SpotifyColors.textSecondary,
                                size: 20,
                              ),
                              const SizedBox(width: 20),
                              _HoverableIcon(
                                icon: Icons.skip_previous,
                                color: SpotifyColors.textPrimary,
                                size: 24,
                                onTap: onPrevious,
                              ),
                              const SizedBox(width: 12),
                              _HoverablePlayButton(
                                isPlaying: isPlaying,
                                onTap: onPlayPause,
                              ),
                              const SizedBox(width: 12),
                              _HoverableIcon(
                                icon: Icons.skip_next,
                                color: SpotifyColors.textPrimary,
                                size: 24,
                                onTap: onNext,
                              ),
                              const SizedBox(width: 20),
                              const _HoverableIcon(
                                icon: Icons.repeat,
                                color: SpotifyColors.textSecondary,
                                size: 20,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Text(
                                '1:24',
                                style: TextStyle(
                                  color: SpotifyColors.textSecondary,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Container(
                                  height: 3,
                                  decoration: BoxDecoration(
                                    color: SpotifyColors.textSecondary
                                        .withValues(alpha: 0.3),
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                  child: FractionallySizedBox(
                                    widthFactor: 0.45,
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: SpotifyColors.textPrimary,
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                '2:58',
                                style: TextStyle(
                                  color: SpotifyColors.textSecondary,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Right side - Volume/extra controls
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          _HoverableIcon(
                            icon: isMuted ? Icons.volume_off : Icons.volume_up,
                            color: SpotifyColors.textSecondary,
                            size: 20,
                            onTap: onMute,
                          ),
                          const SizedBox(width: 12),
                          Container(
                            width: 100,
                            height: 4,
                            decoration: BoxDecoration(
                              color: SpotifyColors.textSecondary,
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: FractionallySizedBox(
                              widthFactor: 0.7,
                              alignment: Alignment.centerLeft,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: SpotifyColors.textPrimary,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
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

          // Mobile layout - original
          return SizedBox(
            height: 64, // fixed height ไม่ overflow
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF282828),
                border: Border(
                  top: BorderSide(color: SpotifyColors.divider, width: 0.5),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  // Album art thumb
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: NetImage(
                      url: imageUrl,
                      width: 44,
                      height: 44,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Song info + Progress bar — Expanded ป้องกัน right overflow
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: SpotifyColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          artist,
                          style: SpotifyText.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        // Progress bar with timestamps
                        Row(
                          children: [
                            const Text(
                              '1:24',
                              style: TextStyle(
                                color: SpotifyColors.textSecondary,
                                fontSize: 10,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Container(
                                height: 2,
                                decoration: BoxDecoration(
                                  color: SpotifyColors.textSecondary.withValues(
                                    alpha: 0.3,
                                  ),
                                  borderRadius: BorderRadius.circular(1),
                                ),
                                child: FractionallySizedBox(
                                  widthFactor: 0.45,
                                  alignment: Alignment.centerLeft,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: SpotifyColors.textPrimary,
                                      borderRadius: BorderRadius.circular(1),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Text(
                              '2:58',
                              style: TextStyle(
                                color: SpotifyColors.textSecondary,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Heart
                  const Icon(
                    Icons.favorite_border,
                    color: SpotifyColors.textSecondary,
                    size: 22,
                  ),
                  const SizedBox(width: 16),
                  // Play/Pause
                  _HoverablePlayButton(
                    isPlaying: isPlaying,
                    onTap: onPlayPause,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
