import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../card_widget.dart';

class HC9CardWidget extends CardWidget {
  const HC9CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: card.hasUrl ? () => _handleCardTap() : null,
      child: Container(
        height: groupHeight ?? 195,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
          gradient: _getGradient(),
        ),
        child: Stack(
          children: [
            // Background Image
            if (card.hasBgImage) _buildBackgroundImage(),
            // Content overlay
            if (card.displayTitle.isNotEmpty) _buildContentOverlay(),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundImage() {
    return Positioned.fill(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
        child: Image.network(
          card.bgImage!.imageUrl!,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              _buildImagePlaceholder(),
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return _buildImagePlaceholder();
          },
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: AppColors.surfaceVariant,
      child: Center(
        child: Icon(
          Icons.image,
          size: AppDimensions.spacing24,
          color: AppColors.textTertiary,
        ),
      ),
    );
  }

  Widget _buildContentOverlay() {
    return Positioned(
      bottom: AppDimensions.paddingMedium,
      left: AppDimensions.paddingMedium,
      right: AppDimensions.paddingMedium,
      child: Text(
        card.displayTitle,
        style: const TextStyle(
          fontSize: 14,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  void _handleCardTap() {
    // TODO: Implement URL handling in Phase 8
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
