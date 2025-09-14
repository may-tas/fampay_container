import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/image_utils.dart';
import '../../utils/style_utils.dart';
import '../card_widget.dart';
import '../formatted_text_widget.dart';

class HC1CardWidget extends CardWidget {
  const HC1CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: card.hasUrl ? () => _handleCardTap() : null,
      child: Container(
        height: groupHeight ?? AppDimensions.spacing64,
        padding: StyleUtils.getCardPadding('HC1'),
        decoration: StyleUtils.createCardDecoration(
          backgroundColor: _getBackgroundColor(),
          borderRadius: StyleUtils.getCardBorderRadius('HC1'),
          boxShadow: StyleUtils.getCardTypeShadow('HC1'),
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
                  _buildTitle(),
                  // Description
                  if (_hasDescription()) ...[
                    const SizedBox(height: AppDimensions.spacing4),
                    _buildDescription(),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    if (card.formattedTitle != null) {
      return FormattedTextWidget(
        formattedText: card.formattedTitle!,
        baseStyle: AppTextStyles.titleSmall.copyWith(
          color: AppColors.textPrimary,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Text(
      card.displayTitle,
      style: AppTextStyles.titleSmall.copyWith(color: AppColors.textPrimary),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildDescription() {
    if (card.formattedDescription != null) {
      return FormattedTextWidget(
        formattedText: card.formattedDescription!,
        baseStyle: AppTextStyles.bodySmall.copyWith(
          color: AppColors.textSecondary,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Text(
      card.displayDescription,
      style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  bool _hasDescription() {
    return card.formattedDescription != null ||
        card.displayDescription.isNotEmpty;
  }

  Widget _buildIcon() {
    if (card.icon?.imageUrl != null) {
      return ImageUtils.buildCardImage(
        cardImage: card.icon!,
        width: AppDimensions.iconXLarge,
        height: AppDimensions.iconXLarge,
        borderRadius: BorderRadius.circular(AppDimensions.iconMedium),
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
