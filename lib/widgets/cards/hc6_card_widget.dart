import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/image_utils.dart';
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
        height: groupHeight ?? 32,
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
        ),
        child: InkWell(
          onTap: card.hasUrl ? _handleCardTap : null,
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingSmall,
              vertical: AppDimensions.paddingSmall,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon
                if (card.hasIcon) _buildIcon(),
                if (card.hasIcon) const SizedBox(width: AppDimensions.spacing8),
                // Text
                Expanded(child: _buildTitle()),
                const SizedBox(width: AppDimensions.spacing8),
                // Arrow
                Icon(
                  Icons.arrow_forward_ios,
                  size: 12,
                  color: _getArrowColor(),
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
          color: _getTextColor(),
        ),
      );
    }

    // Fallback to regular title
    return Text(
      card.displayTitle,
      style: AppTextStyles.labelSmall.copyWith(
        fontWeight: FontWeight.w600,
        color: _getTextColor(),
      ),
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildIcon() {
    if (card.icon?.imageUrl != null) {
      // Use icon size from API, fallback to 16 as specified in JSON
      final iconSize = (card.iconSize?.toDouble() ?? 16.0);

      return Container(
        width: iconSize,
        height: iconSize,
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(4),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: ImageUtils.buildCardImage(
            cardImage: card.icon!,
            width: iconSize,
            height: iconSize,
            fit: BoxFit.cover,
          ),
        ),
      );
    }
    return _buildIconPlaceholder();
  }

  Widget _buildIconPlaceholder() {
    final iconSize = (card.iconSize?.toDouble() ?? 16.0);

    return Container(
      width: iconSize,
      height: iconSize,
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Icon(Icons.person, size: iconSize * 0.7, color: Colors.white),
    );
  }

  void _handleCardTap() {
    if (card.hasUrl) {
      UrlLauncherService.launchURL(card.url!);
    }
  }

  Color _getBackgroundColor() {
    if (card.hasBgColor) {
      return AppColors.fromHex(card.bgColor!);
    }
    return AppColors.surface;
  }

  Color _getTextColor() {
    if (card.hasBgColor) {
      final bgColor = AppColors.fromHex(card.bgColor!);
      // Use simple contrast logic
      final luminance = bgColor.computeLuminance();
      return luminance > 0.5 ? Colors.black87 : Colors.white;
    }
    return AppColors.textPrimary;
  }

  Color _getArrowColor() {
    if (card.hasBgColor) {
      final bgColor = AppColors.fromHex(card.bgColor!);
      // Use simple contrast logic
      final luminance = bgColor.computeLuminance();
      return luminance > 0.5 ? Colors.black54 : Colors.white70;
    }
    return AppColors.textSecondary;
  }
}
