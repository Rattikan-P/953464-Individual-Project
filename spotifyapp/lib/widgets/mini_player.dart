import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import 'network_image_widget.dart';

class MiniPlayer extends StatelessWidget {
  final String title;
  final String artist;
  final bool isPlaying;
  final VoidCallback onPlayPause;

  const MiniPlayer({
    super.key,
    required this.title,
    required this.artist,
    required this.isPlaying,
    required this.onPlayPause,
  });

  @override
  Widget build(BuildContext context) {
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
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                gradient: const LinearGradient(
                  colors: [Color(0xFF9B59B6), Color(0xFF2C3E50)],
                ),
              ),
              child: const Icon(Icons.music_note,
                  color: Colors.white54, size: 22),
            ),
            const SizedBox(width: 12),
            // Song info — Expanded ป้องกัน right overflow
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