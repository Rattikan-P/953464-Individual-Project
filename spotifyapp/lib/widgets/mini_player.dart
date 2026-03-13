import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import 'network_image_widget.dart';

class MiniPlayer extends StatelessWidget {
  final String title;
  final String artist;
  final bool isPlaying;
  final VoidCallback onPlayPause;
  final String imageUrl;

  const MiniPlayer({
    super.key,
    required this.title,
    required this.artist,
    required this.isPlaying,
    required this.onPlayPause,
    this.imageUrl = '',
  });

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width >= 900;

    if (isWeb) {
      // Web layout - centered controls
      return SizedBox(
        height: 64,
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF282828),
            border: Border(
                top: BorderSide(color: SpotifyColors.divider, width: 0.5)),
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
                    const Icon(Icons.favorite_border,
                        color: Colors.white, size: 20),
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
                        const Icon(Icons.shuffle,
                            color: SpotifyColors.textSecondary, size: 20),
                        const SizedBox(width: 20),
                        const Icon(Icons.skip_previous,
                            color: SpotifyColors.textPrimary, size: 24),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: onPlayPause,
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              color: SpotifyColors.textPrimary,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isPlaying ? Icons.pause : Icons.play_arrow,
                              color: Colors.black,
                              size: 20,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.skip_next,
                            color: SpotifyColors.textPrimary, size: 24),
                        const SizedBox(width: 20),
                        const Icon(Icons.repeat,
                            color: SpotifyColors.textSecondary, size: 20),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Text('1:24',
                            style: TextStyle(
                              color: SpotifyColors.textSecondary,
                              fontSize: 11,
                            )),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            height: 3,
                            decoration: BoxDecoration(
                              color: SpotifyColors.textSecondary.withOpacity(0.3),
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
                        const Text('2:58',
                            style: TextStyle(
                              color: SpotifyColors.textSecondary,
                              fontSize: 11,
                            )),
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
                    const Icon(Icons.volume_up,
                        color: SpotifyColors.textSecondary, size: 20),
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
              top: BorderSide(color: SpotifyColors.divider, width: 0.5)),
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
                      const Text('1:24',
                          style: TextStyle(
                            color: SpotifyColors.textSecondary,
                            fontSize: 10,
                          )),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Container(
                          height: 2,
                          decoration: BoxDecoration(
                            color: SpotifyColors.textSecondary.withOpacity(0.3),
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
                      const Text('2:58',
                          style: TextStyle(
                            color: SpotifyColors.textSecondary,
                            fontSize: 10,
                          )),
                    ],
                  ),
                ],
              ),
            ),
            // Heart
            const Icon(Icons.favorite_border,
                color: SpotifyColors.textSecondary, size: 22),
            const SizedBox(width: 16),
            // Play/Pause
            GestureDetector(
              onTap: onPlayPause,
              child: Container(
                width: 36, height: 36,
                decoration: const BoxDecoration(
                  color: SpotifyColors.textPrimary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isPlaying ? Icons.pause : Icons.play_arrow,
                  color: Colors.black,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}