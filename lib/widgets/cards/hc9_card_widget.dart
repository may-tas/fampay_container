import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../utils/gradient_utils.dart';
import '../../utils/image_utils.dart';
import '../../utils/style_utils.dart';
import '../../services/url_launcher_service.dart';
import '../card_widget.dart';
import '../formatted_text_widget.dart';

class HC9CardWidget extends CardWidget {
  const HC9CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        height: groupHeight ?? 195,
        decoration: StyleUtils.createCardDecoration(
          backgroundColor: _getBackgroundColor(),
          gradient: _getGradient(),
          borderRadius: StyleUtils.getCardBorderRadius('HC9'),
          boxShadow: StyleUtils.getCardTypeShadow('HC9'),
        ),
        child: InkWell(
          onTap: card.hasUrl ? _handleCardTap : null,
          borderRadius: BorderRadius.circular(
            StyleUtils.getCardBorderRadius('HC9'),
          ),
          child: Stack(
            children: [
              // Background Image
              if (card.hasBgImage) _buildBackgroundImage(),
              // Content overlay
              if (_hasContent()) _buildContentOverlay(),
            ],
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
        borderRadius: BorderRadius.circular(
          StyleUtils.getCardBorderRadius('HC9'),
        ),
      ),
    );
  }

  bool _hasContent() {
    return card.formattedTitle != null || card.displayTitle.isNotEmpty;
  }

  Color _getBackgroundColor() {
    if (card.hasBgColor) {
      return AppColors.fromHex(card.bgColor!);
    }
    return AppColors.primary;
  }

  Widget _buildContentOverlay() {
    return Positioned(
      bottom: AppDimensions.paddingMedium,
      left: AppDimensions.paddingMedium,
      right: AppDimensions.paddingMedium,
      child: _buildTitle(),
    );
  }

  Widget _buildTitle() {
    if (card.formattedTitle != null) {
      return FormattedTextWidget(
        formattedText: card.formattedTitle!,
        baseStyle: const TextStyle(
          fontSize: 14,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Text(
      card.displayTitle,
      style: const TextStyle(
        fontSize: 14,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  void _handleCardTap() {
    if (card.hasUrl) {
      UrlLauncherService.launchURL(card.url!);
    }
  }

  LinearGradient _getGradient() {
    if (card.hasBgGradient && card.bgGradient!.colors.isNotEmpty) {
      return GradientUtils.fromGradientModel(card.bgGradient!);
    }

    // Default gradient from design
    return GradientUtils.createLinearGradient(
      colors: ['#FBAF03', '#FFD428'],
      angle: 45,
    );
  }
}
