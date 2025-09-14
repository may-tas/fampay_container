import 'package:fampay_container/constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../card_widget.dart';

class HC5CardWidget extends CardWidget {
  const HC5CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    // HC5: Image Card - placeholder implementation for Phase 4
    return Container(
      height: groupHeight ?? 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[300],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            // Background Image placeholder
            Positioned.fill(
              child: Container(
                color: const Color(0xFFFFF4E6), // Light yellow background
                child: const Center(
                  child: Icon(Icons.image, size: 40, color: Colors.grey),
                ),
              ),
            ),
            // Content overlay if needed
            if (card.displayTitle.isNotEmpty)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        AppColors.textPrimary.withAlpha((0.7 * 255).toInt()),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Text(
                    card.displayTitle,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
