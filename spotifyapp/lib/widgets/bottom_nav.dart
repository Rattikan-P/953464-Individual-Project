// widgets/bottom_nav.dart
// P'tao Concept: BottomNavigationBar, SafeArea

import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class SpotifyBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const SpotifyBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0A0A0A),
        border: Border(
          top: BorderSide(color: SpotifyColors.divider, width: 0.5),
        ),
      ),
      // P'tao Concept: SafeArea → เพิ่ม bottom padding อัตโนมัติ
      // ไม่กำหนด height ตายตัว → SafeArea จัดการให้ทุก device
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              _navItem(
                context,
                0,
                Icons.home_filled,
                Icons.home_outlined,
                'Home',
              ),
              _navItem(
                context,
                1,
                Icons.search,
                Icons.search_outlined,
                'Search',
              ),
              _navItem(
                context,
                2,
                Icons.library_music,
                Icons.library_music_outlined,
                'Your Library',
              ),
              _navItem(
                context,
                3,
                Icons.people,
                Icons.people_outline,
                'Premium',
              ),
              _navItem(context, 4, Icons.add_box, Icons.add, 'Create'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    BuildContext context,
    int index,
    IconData activeIcon,
    IconData inactiveIcon,
    String label,
  ) {
    final isActive = currentIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isActive ? activeIcon : inactiveIcon,
              color: isActive
                  ? SpotifyColors.textPrimary
                  : SpotifyColors.textMuted,
              size: 24,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                color: isActive
                    ? SpotifyColors.textPrimary
                    : SpotifyColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
