import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/gradient_utils.dart';
import '../../utils/image_utils.dart';
import '../../services/url_launcher_service.dart';
import '../card_widget.dart';
import '../formatted_text_widget.dart';

class HC5CardWidget extends CardWidget {
  const HC5CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:
          const BoxDecoration(), // Explicitly no decoration to override parent
      child: GestureDetector(
        onTap: card.hasUrl ? _handleCardTap : null,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
          child: Container(
            height: groupHeight ?? 200,
            decoration: BoxDecoration(
              color: _getBackgroundColor(),
              gradient: _getBackgroundGradient(),
            ),
            child: Stack(
              fit: StackFit.expand,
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
    return ImageUtils.buildCardImage(
      cardImage: card.bgImage!,
      fit: BoxFit.cover,
    );
  }

  bool _hasContent() {
    // For formatted title, check if entities have actual text content first
    if (card.formattedTitle != null) {
      final entities = card.formattedTitle!.entities;
      final hasEntityContent = entities.any(
        (entity) => entity.text.trim().isNotEmpty,
      );
      if (hasEntityContent) {
        return true;
      }
    }

    // Check displayTitle, but exclude placeholders and template patterns
    final cleanTitle = card.displayTitle.trim();
    if (cleanTitle.isNotEmpty) {
      // Exclude common placeholders and template patterns
      if (cleanTitle == '{}' ||
          cleanTitle == '[]' ||
          cleanTitle == '()' ||
          RegExp(r'^[{}\[\]()]+$').hasMatch(cleanTitle) ||
          RegExp(r'^[{}\s\n]+$').hasMatch(cleanTitle)) {
        return false; // These are just placeholders
      }
      return true;
    }

    return false;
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
        padding: const EdgeInsets.all(AppDimensions.paddingMedium),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black54],
          ),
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
