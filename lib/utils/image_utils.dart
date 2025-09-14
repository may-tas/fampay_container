import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../models/card_image_model.dart';

class ImageUtils {
  ImageUtils._();

  /// Build network image with proper error handling and loading states
  static Widget buildNetworkImage({
    required String imageUrl,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    BorderRadius? borderRadius,
    Widget? placeholder,
    Widget? errorWidget,
    double? aspectRatio,
  }) {
    Widget imageWidget = Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;

        return placeholder ??
            _buildImagePlaceholder(
              width: width,
              height: height,
              aspectRatio: aspectRatio,
            );
      },
      errorBuilder: (context, error, stackTrace) {
        return errorWidget ??
            _buildImageError(
              width: width,
              height: height,
              aspectRatio: aspectRatio,
            );
      },
    );

    if (borderRadius != null) {
      imageWidget = ClipRRect(borderRadius: borderRadius, child: imageWidget);
    }

    if (aspectRatio != null) {
      imageWidget = AspectRatio(aspectRatio: aspectRatio, child: imageWidget);
    }

    return imageWidget;
  }

  /// Build image from CardImageModel
  static Widget buildCardImage({
    required CardImageModel cardImage,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    BorderRadius? borderRadius,
    Widget? placeholder,
    Widget? errorWidget,
  }) {
    if (cardImage.imageUrl == null || cardImage.imageUrl!.isEmpty) {
      return errorWidget ??
          _buildImageError(
            width: width,
            height: height,
            aspectRatio: cardImage.aspectRatio,
          );
    }

    return buildNetworkImage(
      imageUrl: cardImage.imageUrl!,
      width: width,
      height: height,
      fit: fit,
      borderRadius: borderRadius,
      placeholder: placeholder,
      errorWidget: errorWidget,
      aspectRatio: cardImage.aspectRatio,
    );
  }

  /// Build image placeholder while loading
  static Widget _buildImagePlaceholder({
    double? width,
    double? height,
    double? aspectRatio,
  }) {
    Widget placeholder = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.image_outlined,
              size: AppDimensions.iconMedium,
              color: AppColors.textTertiary,
            ),
            const SizedBox(height: AppDimensions.spacing4),
            SizedBox(
              width: AppDimensions.iconSmall,
              height: AppDimensions.iconSmall,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.textTertiary,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (aspectRatio != null) {
      placeholder = AspectRatio(aspectRatio: aspectRatio, child: placeholder);
    }

    return placeholder;
  }

  /// Build image error widget
  static Widget _buildImageError({
    double? width,
    double? height,
    double? aspectRatio,
  }) {
    Widget errorWidget = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.broken_image_outlined,
              size: AppDimensions.iconMedium,
              color: AppColors.textTertiary,
            ),
            const SizedBox(height: AppDimensions.spacing4),
            Text(
              'Failed to load',
              style: TextStyle(fontSize: 10, color: AppColors.textTertiary),
            ),
          ],
        ),
      ),
    );

    if (aspectRatio != null) {
      errorWidget = AspectRatio(aspectRatio: aspectRatio, child: errorWidget);
    }

    return errorWidget;
  }

  /// Calculate aspect ratio from width and height
  static double? calculateAspectRatio(int? width, int? height) {
    if (width == null || height == null || width <= 0 || height <= 0) {
      return null;
    }
    return width / height;
  }

  /// Get appropriate fit for different card types
  static BoxFit getFitForCardType(String cardType) {
    switch (cardType.toUpperCase()) {
      case 'HC1':
        return BoxFit.cover;
      case 'HC3':
        return BoxFit.cover;
      case 'HC5':
        return BoxFit.cover;
      case 'HC6':
        return BoxFit.cover;
      case 'HC9':
        return BoxFit.cover;
      default:
        return BoxFit.cover;
    }
  }

  /// Get default border radius for card images
  static BorderRadius getCardImageBorderRadius(String cardType) {
    switch (cardType.toUpperCase()) {
      case 'HC1':
        return BorderRadius.circular(AppDimensions.borderRadiusLarge);
      case 'HC3':
        return BorderRadius.circular(AppDimensions.borderRadiusLarge);
      case 'HC5':
        return BorderRadius.circular(AppDimensions.borderRadiusLarge);
      case 'HC6':
        return BorderRadius.circular(AppDimensions.iconSmall / 2);
      case 'HC9':
        return BorderRadius.circular(AppDimensions.borderRadiusLarge);
      default:
        return BorderRadius.circular(AppDimensions.borderRadiusLarge);
    }
  }
}
