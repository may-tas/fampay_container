import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_text_styles.dart';
import '../card_widget.dart';

class HC6CardWidget extends CardWidget {
  const HC6CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: card.hasUrl ? () => _handleCardTap() : null,
      child: Container(
        height: groupHeight ?? AppDimensions.spacing32,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingSmall,
          vertical: AppDimensions.spacing4,
        ),
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusXLarge),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            if (card.hasIcon) _buildIcon(),
            if (card.hasIcon) const SizedBox(width: AppDimensions.spacing8),
            // Text
            Flexible(
              child: Text(
                card.displayTitle,
                style: AppTextStyles.labelSmall.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: AppDimensions.spacing8),
            // Arrow
            Icon(
              Icons.arrow_forward_ios,
              size: AppDimensions.spacing12,
              color: AppColors.textPrimary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    if (card.icon?.imageUrl != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.iconSmall / 2),
        child: Image.network(
          card.icon!.imageUrl!,
          width: AppDimensions.iconSmall,
          height: AppDimensions.iconSmall,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildIconPlaceholder(),
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return _buildIconPlaceholder();
          },
        ),
      );
    }
    return _buildIconPlaceholder();
  }

  Widget _buildIconPlaceholder() {
    return Container(
      width: AppDimensions.iconSmall,
      height: AppDimensions.iconSmall,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.image,
        size: AppDimensions.spacing12,
        color: AppColors.textTertiary,
      ),
    );
  }

  void _handleCardTap() {
    // TODO: Implement URL handling in Phase 8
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
