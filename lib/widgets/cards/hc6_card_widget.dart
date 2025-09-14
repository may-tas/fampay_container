import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/image_utils.dart';
import '../../utils/style_utils.dart';
import '../../services/url_launcher_service.dart';
import '../card_widget.dart';
import '../formatted_text_widget.dart';

class HC6CardWidget extends CardWidget {
  const HC6CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        height: groupHeight ?? AppDimensions.spacing32,
        decoration: StyleUtils.createCardDecoration(
          backgroundColor: _getBackgroundColor(),
          borderRadius: StyleUtils.getCardBorderRadius('HC6'),
          boxShadow: StyleUtils.getCardTypeShadow('HC6'),
        ),
        child: InkWell(
          onTap: card.hasUrl ? _handleCardTap : null,
          borderRadius: BorderRadius.circular(
            StyleUtils.getCardBorderRadius('HC6'),
          ),
          child: Padding(
            padding: StyleUtils.getCardPadding('HC6'),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon
                if (card.hasIcon) _buildIcon(),
                if (card.hasIcon) const SizedBox(width: AppDimensions.spacing8),
                // Text
                Flexible(child: _buildTitle()),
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
        ),
      ),
    );
  }

  Widget _buildTitle() {
    if (card.formattedTitle != null) {
      return FormattedTextWidget(
        formattedText: card.formattedTitle!,
        baseStyle: AppTextStyles.labelSmall.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Text(
      card.displayTitle,
      style: AppTextStyles.labelSmall.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildIcon() {
    if (card.icon?.imageUrl != null) {
      return ImageUtils.buildCardImage(
        cardImage: card.icon!,
        width: AppDimensions.iconSmall,
        height: AppDimensions.iconSmall,
        borderRadius: BorderRadius.circular(AppDimensions.iconSmall / 2),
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
    if (card.hasUrl) {
      UrlLauncherService.launchURL(card.url!);
    }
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
