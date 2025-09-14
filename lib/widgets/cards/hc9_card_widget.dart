import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../card_widget.dart';

class HC9CardWidget extends CardWidget {
  const HC9CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    // HC9: Dynamic Width Card - placeholder implementation for Phase 4
    return Container(
      height: groupHeight ?? 195,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: _getGradient(),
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
                    child: Icon(Icons.image, size: 30, color: Colors.grey),
                  ),
                ),
              ),
            ),
          // Content overlay if needed
          if (card.displayTitle.isNotEmpty)
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Text(
                card.displayTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }

  LinearGradient _getGradient() {
    if (card.hasBgGradient && card.bgGradient!.colors.isNotEmpty) {
      try {
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: card.bgGradient!.colors
              .map((colorString) => _parseColor(colorString))
              .toList(),
        );
      } catch (e) {
        // Fallback gradient
      }
    }

    // Default gradient from design
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFFBAF03), Color(0xFFFFD428)],
    );
  }

  Color _parseColor(String hexColor) {
    try {
      return AppColors.fromHex(hexColor);
    } catch (e) {
      return const Color(0xFFFBAF03);
    }
  }
}
