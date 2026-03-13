// widgets/network_image_widget.dart
// Helper widget โหลดรูปจาก URL พร้อม fallback gradient

import 'package:flutter/material.dart';

class NetImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final List<Color> fallbackColors;

  const NetImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.fallbackColors = const [Color(0xFF9B59B6), Color(0xFF1a1a2e)],
  });

  @override
  Widget build(BuildContext context) {
    Widget image;

    if (url.isEmpty) {
      image = _fallback();
    } else {
      image = Image.network(
        url,
        width: width,
        height: height,
        fit: fit,
        // แสดง loading indicator ขณะโหลด
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return _fallback();
        },
        // ถ้าโหลดไม่ได้ให้แสดง fallback gradient
        errorBuilder: (context, error, stack) => _fallback(),
      );
    }

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }
    return image;
  }

  Widget _fallback() => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: fallbackColors,
          ),
        ),
        child: const Center(
          child: Icon(Icons.music_note, color: Colors.white30, size: 24),
        ),
      );
}