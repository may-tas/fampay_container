import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/gradient_utils.dart';
import '../../utils/image_utils.dart';
import '../../utils/style_utils.dart';
import '../card_widget.dart';
import '../formatted_text_widget.dart';

class HC3CardWidget extends CardWidget {
  const HC3CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: _handleLongPress,
      onTap: card.hasUrl ? () => _handleCardTap() : null,
      child: Container(
        height: groupHeight ?? 600,
        decoration: StyleUtils.createCardDecoration(
          backgroundColor: _getBackgroundColor(),
          gradient: _getBackgroundGradient(),
          borderRadius: StyleUtils.getCardBorderRadius('HC3'),
          boxShadow: StyleUtils.getCardTypeShadow('HC3'),
        ),
        child: Stack(
          children: [
            // Background Image
            if (card.hasBgImage) _buildBackgroundImage(),
            // Dark overlay for text readability
            Positioned.fill(
              child: Container(
                decoration: StyleUtils.createTextOverlay(
                  opacity: 0.4,
                  borderRadius: StyleUtils.getCardBorderRadius('HC3'),
                ),
              ),
            ),
            // Content overlay
            Positioned(
              left: AppDimensions.paddingLarge,
              right: AppDimensions.paddingLarge,
              bottom: card.hasCTA ? 100 : AppDimensions.paddingLarge,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitle(),
                  if (_hasDescription()) ...[
                    const SizedBox(height: AppDimensions.spacing8),
                    _buildDescription(),
                  ],
                ],
              ),
            ),
            // CTA Button
            if (card.hasCTA) _buildCTAButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    if (card.formattedTitle != null) {
      return FormattedTextWidget(
        formattedText: card.formattedTitle!,
        baseStyle: AppTextStyles.headlineMedium.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Text(
      card.displayTitle,
      style: AppTextStyles.headlineMedium.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildDescription() {
    if (card.formattedDescription != null) {
      return FormattedTextWidget(
        formattedText: card.formattedDescription!,
        baseStyle: AppTextStyles.bodyLarge.copyWith(color: Colors.white),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Text(
      card.displayDescription,
      style: AppTextStyles.bodyLarge.copyWith(color: Colors.white),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  bool _hasDescription() {
    return card.formattedDescription != null ||
        card.displayDescription.isNotEmpty;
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
    return AppColors.primary; // Default purple color from design
  }

  Widget _buildBackgroundImage() {
    return Positioned.fill(
      child: ImageUtils.buildCardImage(
        cardImage: card.bgImage!,
        fit: BoxFit.cover,
        borderRadius: BorderRadius.circular(
          StyleUtils.getCardBorderRadius('HC3'),
        ),
      ),
    );
  }

  Widget _buildCTAButton() {
    final cta = card.cta.first;
    return Positioned(
      left: AppDimensions.paddingLarge,
      right: AppDimensions.paddingLarge,
      bottom: AppDimensions.paddingLarge,
      child: ElevatedButton(
        onPressed: () => _handleCTATap(cta.url),
        style: ElevatedButton.styleFrom(
          backgroundColor: cta.bgColor != null
              ? AppColors.fromHex(cta.bgColor!)
              : Colors.black,
          foregroundColor: cta.textColor != null
              ? AppColors.fromHex(cta.textColor!)
              : Colors.white,
          padding: const EdgeInsets.symmetric(
            vertical: AppDimensions.paddingMedium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppDimensions.borderRadiusMedium,
            ),
          ),
        ),
        child: Text(cta.text, style: AppTextStyles.labelLarge),
      ),
    );
  }

  void _handleCardTap() {
    // TODO: Implement URL handling in Phase 8
  }

  void _handleLongPress() {
    // Show dismiss/remind later options for HC3 cards
    _showActionDialog();
  }

  void _showActionDialog() {
    // TODO: Implement action dialog in Phase 8
  }

  void _handleCTATap(String? url) {
    // TODO: Implement CTA URL handling in Phase 8
  }
}
