import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_text_styles.dart';
import '../card_widget.dart';

class HC5CardWidget extends CardWidget {
  const HC5CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: card.hasUrl ? () => _handleCardTap() : null,
      child: Container(
        height: groupHeight ?? 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
          color: AppColors.surfaceVariant,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
          child: Stack(
            children: [
              // Background Image
              if (card.hasBgImage)
                _buildBackgroundImage()
              else
                _buildImagePlaceholder(),
              // Content overlay if needed
              if (card.displayTitle.isNotEmpty) _buildContentOverlay(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundImage() {
    return Positioned.fill(
      child: Image.network(
        card.bgImage!.imageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildImagePlaceholder(),
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _buildImagePlaceholder();
        },
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: AppColors.warning.withValues(alpha: 0.1),
      child: Center(
        child: Icon(
          Icons.image,
          size: AppDimensions.iconXLarge,
          color: AppColors.textTertiary,
        ),
      ),
    );
  }

  Widget _buildContentOverlay() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.paddingMedium),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black.withValues(alpha: 0.7), Colors.transparent],
          ),
        ),
        child: Text(
          card.displayTitle,
          style: AppTextStyles.bodyLarge.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  void _handleCardTap() {
    // TODO: Implement URL handling in Phase 8
  }
}
