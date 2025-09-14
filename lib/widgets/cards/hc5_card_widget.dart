import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/gradient_utils.dart';
import '../../utils/image_utils.dart';
import '../../utils/style_utils.dart';
import '../../services/url_launcher_service.dart';
import '../card_widget.dart';
import '../formatted_text_widget.dart';

class HC5CardWidget extends CardWidget {
  const HC5CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        height: groupHeight ?? 200,
        decoration: StyleUtils.createCardDecoration(
          backgroundColor: _getBackgroundColor(),
          gradient: _getBackgroundGradient(),
          borderRadius: StyleUtils.getCardBorderRadius('HC5'),
          boxShadow: StyleUtils.getCardTypeShadow('HC5'),
        ),
        child: InkWell(
          onTap: card.hasUrl ? _handleCardTap : null,
          borderRadius: BorderRadius.circular(
            StyleUtils.getCardBorderRadius('HC5'),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(
              StyleUtils.getCardBorderRadius('HC5'),
            ),
            child: Stack(
              children: [
                // Background Image
                if (card.hasBgImage)
                  _buildBackgroundImage()
                else
                  _buildImagePlaceholder(),
                // Content overlay if needed
                if (_hasContent()) _buildContentOverlay(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundImage() {
    return Positioned.fill(
      child: ImageUtils.buildCardImage(
        cardImage: card.bgImage!,
        fit: BoxFit.cover,
      ),
    );
  }

  bool _hasContent() {
    return card.formattedTitle != null || card.displayTitle.isNotEmpty;
  }

  Gradient? _getBackgroundGradient() {
    if (card.hasBgGradient) {
      return GradientUtils.fromGradientModel(card.bgGradient!);
    }
    return null;
  }

  Color _getBackgroundColor() {
    if (card.hasBgColor) {
      return AppColors.fromHex(card.bgColor!);
    }
    return AppColors.surfaceVariant;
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
        padding: StyleUtils.getCardPadding('HC5'),
        decoration: StyleUtils.createTextOverlay(
          opacity: 0.7,
          borderRadius: StyleUtils.getCardBorderRadius('HC5'),
        ),
        child: _buildTitle(),
      ),
    );
  }

  Widget _buildTitle() {
    if (card.formattedTitle != null) {
      return FormattedTextWidget(
        formattedText: card.formattedTitle!,
        baseStyle: AppTextStyles.bodyLarge.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Text(
      card.displayTitle,
      style: AppTextStyles.bodyLarge.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  void _handleCardTap() {
    if (card.hasUrl) {
      HapticFeedback.lightImpact();
      UrlLauncherService.launchURL(card.url!);
    }
  }
}
