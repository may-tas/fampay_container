import 'package:flutter/material.dart';
import '../card_widget.dart';

class HC1CardWidget extends CardWidget {
  const HC1CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    // HC1: Small Display Card - placeholder implementation for Phase 4
    return Container(
      height: groupHeight ?? 64,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // Icon placeholder
          if (card.hasIcon)
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.image, color: Colors.grey),
            ),
          if (card.hasIcon) const SizedBox(width: 12),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  card.displayTitle,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (card.displayDescription.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    card.displayDescription,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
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
