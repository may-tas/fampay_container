import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

class StyleUtils {
  StyleUtils._();

  /// Create card shadow based on elevation level
  static List<BoxShadow> getCardShadow({
    double elevation = 2.0,
    Color? shadowColor,
    double blurRadius = 8.0,
    Offset offset = const Offset(0, 2),
  }) {
    return [
      BoxShadow(
        color: (shadowColor ?? AppColors.shadow).withValues(
          alpha: elevation * 0.05,
        ),
        blurRadius: blurRadius,
        spreadRadius: 0,
        offset: offset,
      ),
    ];
  }

  /// Get card shadow for specific card types
  static List<BoxShadow> getCardTypeShadow(String cardType) {
    switch (cardType.toUpperCase()) {
      case 'HC1':
        return getCardShadow(elevation: 1.0);
      case 'HC3':
        return getCardShadow(elevation: 3.0, offset: const Offset(0, 4));
      case 'HC5':
        return getCardShadow(elevation: 2.0);
      case 'HC6':
        return []; // No shadow for small cards
      case 'HC9':
        return getCardShadow(elevation: 4.0, offset: const Offset(0, 6));
      default:
        return getCardShadow();
    }
  }

  /// Create rounded container with proper styling
  static BoxDecoration createCardDecoration({
    Color? backgroundColor,
    Gradient? gradient,
    double borderRadius = 12.0,
    List<BoxShadow>? boxShadow,
    Border? border,
  }) {
    return BoxDecoration(
      color: gradient == null ? backgroundColor : null,
      gradient: gradient,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: boxShadow,
      border: border,
    );
  }

  /// Get border radius for card types
  static double getCardBorderRadius(String cardType) {
    switch (cardType.toUpperCase()) {
      case 'HC1':
        return AppDimensions.borderRadiusLarge;
      case 'HC3':
        return AppDimensions.borderRadiusLarge;
      case 'HC5':
        return AppDimensions.borderRadiusLarge;
      case 'HC6':
        return AppDimensions.borderRadiusXLarge;
      case 'HC9':
        return AppDimensions.borderRadiusLarge;
      default:
        return AppDimensions.borderRadiusLarge;
    }
  }

  /// Create overlay decoration (for text on images)
  static BoxDecoration createOverlayDecoration({
    List<Color>? gradientColors,
    AlignmentGeometry begin = Alignment.bottomCenter,
    AlignmentGeometry end = Alignment.topCenter,
    Color? backgroundColor,
    double borderRadius = 0.0,
  }) {
    return BoxDecoration(
      color: backgroundColor,
      gradient: gradientColors != null
          ? LinearGradient(begin: begin, end: end, colors: gradientColors)
          : null,
      borderRadius: borderRadius > 0
          ? BorderRadius.only(
              bottomLeft: Radius.circular(borderRadius),
              bottomRight: Radius.circular(borderRadius),
            )
          : null,
    );
  }

  /// Create dark overlay for text readability
  static BoxDecoration createTextOverlay({
    double opacity = 0.6,
    double borderRadius = 0.0,
  }) {
    return createOverlayDecoration(
      gradientColors: [
        Colors.black.withValues(alpha: opacity),
        Colors.transparent,
      ],
      borderRadius: borderRadius,
    );
  }

  /// Create button decoration
  static BoxDecoration createButtonDecoration({
    Color? backgroundColor,
    Color? borderColor,
    double borderRadius = 8.0,
    double borderWidth = 1.0,
    List<BoxShadow>? boxShadow,
  }) {
    return BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(borderRadius),
      border: borderColor != null
          ? Border.all(color: borderColor, width: borderWidth)
          : null,
      boxShadow: boxShadow,
    );
  }

  /// Create elevated button style
  static BoxDecoration createElevatedButtonDecoration({
    Color backgroundColor = const Color(0xFF000000),
    double borderRadius = 6.0,
  }) {
    return createButtonDecoration(
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      boxShadow: [
        BoxShadow(
          color: backgroundColor.withValues(alpha: 0.3),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  /// Create outlined button style
  static BoxDecoration createOutlinedButtonDecoration({
    Color borderColor = const Color(0xFF000000),
    double borderRadius = 6.0,
    double borderWidth = 1.5,
  }) {
    return createButtonDecoration(
      backgroundColor: Colors.transparent,
      borderColor: borderColor,
      borderRadius: borderRadius,
      borderWidth: borderWidth,
    );
  }

  /// Apply safe area insets for card positioning
  static EdgeInsets getCardMargin({
    double horizontal = 16.0,
    double vertical = 8.0,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return EdgeInsets.only(
      left: horizontal,
      right: horizontal,
      top: isFirst ? vertical * 1.5 : vertical / 2,
      bottom: isLast ? vertical * 1.5 : vertical / 2,
    );
  }

  /// Get padding for card content
  static EdgeInsets getCardPadding(String cardType) {
    switch (cardType.toUpperCase()) {
      case 'HC1':
        return const EdgeInsets.all(AppDimensions.paddingMedium);
      case 'HC3':
        return const EdgeInsets.all(AppDimensions.paddingLarge);
      case 'HC5':
        return const EdgeInsets.all(AppDimensions.paddingMedium);
      case 'HC6':
        return const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingSmall,
          vertical: AppDimensions.spacing4,
        );
      case 'HC9':
        return const EdgeInsets.all(AppDimensions.paddingMedium);
      default:
        return const EdgeInsets.all(AppDimensions.paddingMedium);
    }
  }
}
