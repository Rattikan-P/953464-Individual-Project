// widgets/search_bar_widget.dart
// ── Search Bar ─────────────────────────────────────────────────────────────
// P'tao Concept:
//   - TextField       → รับ input text จาก user
//   - TextEditingController → ควบคุมและอ่านค่าจาก TextField
//   - FocusNode       → จัดการ keyboard focus

import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class SearchBarWidget extends StatefulWidget {
  final ValueChanged<String> onSearch;

  const SearchBarWidget({super.key, required this.onSearch});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  // P'tao Concept: TextEditingController → ใช้ควบคุม TextField
  final TextEditingController _controller = TextEditingController();
  // P'tao Concept: FocusNode → จัดการว่า TextField focused อยู่ไหม
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    // ฟัง focus event เพื่ออัพเดท UI
    _focusNode.addListener(() {
      setState(() => _isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    // P'tao Concept: dispose controller/focusNode เสมอเพื่อป้องกัน memory leak
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: _isFocused
                    ? SpotifyColors.surfaceHigh
                    : SpotifyColors.surfaceCard,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _isFocused
                      ? SpotifyColors.primary.withValues(alpha: 0.6)
                      : Colors.transparent,
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 12),
                    child: Icon(
                      Icons.search,
                      color: SpotifyColors.textSecondary,
                      size: 20,
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      // P'tao Concept: เชื่อม controller กับ TextField
                      controller: _controller,
                      focusNode: _focusNode,
                      onChanged: widget.onSearch,
                      style: SpotifyText.bodyMedium.copyWith(
                        color: SpotifyColors.textPrimary,
                        fontSize: 14,
                      ),
                      // P'tao Concept: keyboardType → กำหนดชนิดของ keyboard
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.search,
                      decoration: const InputDecoration(
                        hintText: 'Find in playlist',
                        hintStyle: TextStyle(
                          color: SpotifyColors.textMuted,
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 13,
                        ),
                      ),
                    ),
                  ),
                  if (_controller.text.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _controller.clear();
                        widget.onSearch('');
                      },
                      child: const Padding(
                        padding: EdgeInsets.only(right: 12),
                        child: Icon(
                          Icons.close,
                          color: SpotifyColors.textSecondary,
                          size: 18,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          // Cancel button ปรากฏเมื่อ focused
          if (_isFocused) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                _controller.clear();
                widget.onSearch('');
                _focusNode.unfocus();
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: SpotifyColors.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
