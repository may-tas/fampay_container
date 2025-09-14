import 'package:flutter/material.dart';
import '../card_widget.dart';

class HC6CardWidget extends CardWidget {
  const HC6CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    // HC6: Small Card with Arrow - placeholder implementation for Phase 4
    return Container(
      height: groupHeight ?? 32,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon placeholder
          if (card.hasIcon)
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.image, size: 12, color: Colors.grey),
            ),
          if (card.hasIcon) const SizedBox(width: 8),
          // Text
          Flexible(
            child: Text(
              card.displayTitle,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          // Arrow
          const Icon(Icons.arrow_forward_ios, size: 12, color: Colors.black),
        ],
      ),
    );
  }

  Color _getBackgroundColor() {
    if (card.hasBgColor) {
      return _parseColor(card.bgColor!);
    }
    return const Color(0xFFFBAF03); // Default yellow color from design
  }

  Color _parseColor(String hexColor) {
    try {
      String cleanHex = hexColor.replaceAll('#', '');
      if (cleanHex.length == 6) {
        cleanHex = 'FF$cleanHex';
      }
      return Color(int.parse(cleanHex, radix: 16));
    } catch (e) {
      return const Color(0xFFFBAF03);
    }
  }
}
