import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_text_styles.dart';
import '../card_widget.dart';

class HC1CardWidget extends CardWidget {
  const HC1CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: card.hasUrl ? () => _handleCardTap() : null,
      child: Container(
        height: groupHeight ?? AppDimensions.spacing64,
        padding: const EdgeInsets.all(AppDimensions.paddingSmall),
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
        ),
        child: Row(
          children: [
            // Icon
            if (card.hasIcon) _buildIcon(),
            if (card.hasIcon) const SizedBox(width: AppDimensions.spacing12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Title
                  Text(
                    card.displayTitle,
                    style: AppTextStyles.titleSmall.copyWith(
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  // Description
                  if (card.displayDescription.isNotEmpty) ...[
                    const SizedBox(height: AppDimensions.spacing4),
                    Text(
                      card.displayDescription,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    if (card.icon?.imageUrl != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.iconMedium),
        child: Image.network(
          card.icon!.imageUrl!,
          width: AppDimensions.iconXLarge,
          height: AppDimensions.iconXLarge,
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
      width: AppDimensions.iconXLarge,
      height: AppDimensions.iconXLarge,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.image,
        color: AppColors.textTertiary,
        size: AppDimensions.iconMedium,
      ),
    );
  }

  void _handleCardTap() {
    // TODO: Implement URL handling in Phase 8
  }

  Color _getBackgroundColor() {
    if (card.hasBgColor) {
      return AppColors.fromHex(card.bgColor!);
    }
    return AppColors.warning; // Default yellow color from design
  }
}
