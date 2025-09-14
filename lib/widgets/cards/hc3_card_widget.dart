import 'package:flutter/material.dart';
import '../card_widget.dart';

class HC3CardWidget extends CardWidget {
  const HC3CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    // HC3: Big Display Card - placeholder implementation for Phase 4
    return Container(
      height: groupHeight ?? 600,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: _getBackgroundColor(),
      ),
      child: Stack(
        children: [
          // Background Image placeholder
          if (card.hasBgImage)
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(Icons.image, size: 50, color: Colors.grey),
                  ),
                ),
              ),
            ),
          // Content overlay
          Positioned(
            left: 20,
            right: 20,
            bottom: 80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card.displayTitle,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                if (card.displayDescription.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    card.displayDescription,
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          // CTA Button
          if (card.hasCTA)
            Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Handle CTA action in Phase 8
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  card.cta.first.text,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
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
    return const Color(0xFF6366F1); // Default purple color from design
  }

  Color _parseColor(String hexColor) {
    try {
      String cleanHex = hexColor.replaceAll('#', '');
      if (cleanHex.length == 6) {
        cleanHex = 'FF$cleanHex';
      }
      return Color(int.parse(cleanHex, radix: 16));
    } catch (e) {
      return const Color(0xFF6366F1);
    }
  }
}
