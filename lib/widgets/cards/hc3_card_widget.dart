import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_text_styles.dart';
import '../card_widget.dart';

class HC3CardWidget extends CardWidget {
  const HC3CardWidget({super.key, required super.card, super.groupHeight});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: card.hasUrl ? () => _handleCardTap() : null,
      child: Container(
        height: groupHeight ?? 600,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
          color: _getBackgroundColor(),
        ),
        child: Stack(
          children: [
            // Background Image
            if (card.hasBgImage) _buildBackgroundImage(),
            // Content overlay
            Positioned(
              left: AppDimensions.paddingLarge,
              right: AppDimensions.paddingLarge,
              bottom: card.hasCTA ? 100 : AppDimensions.paddingLarge,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card.displayTitle,
                    style: AppTextStyles.headlineMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (card.displayDescription.isNotEmpty) ...[
                    const SizedBox(height: AppDimensions.spacing8),
                    Text(
                      card.displayDescription,
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: Colors.white,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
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

  Color _getBackgroundColor() {
    if (card.hasBgColor) {
      return AppColors.fromHex(card.bgColor!);
    }
    return AppColors.primary; // Default purple color from design
  }

  Widget _buildBackgroundImage() {
    return Positioned.fill(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
        child: Image.network(
          card.bgImage!.imageUrl!,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              _buildImagePlaceholder(),
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return _buildImagePlaceholder();
          },
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: AppColors.surfaceVariant,
      child: Center(
        child: Icon(
          Icons.image,
          size: AppDimensions.iconXLarge * 1.5,
          color: AppColors.textTertiary,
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

  void _handleCTATap(String? url) {
    // TODO: Implement CTA URL handling in Phase 8
  }
}
