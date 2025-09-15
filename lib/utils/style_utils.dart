import 'package:fampay_container/constants/app_constants.dart';
import 'package:flutter/material.dart';
import '../constants/app_dimensions.dart';

class StyleUtils {
  StyleUtils._();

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
      case AppConstants.hc1:
        return const EdgeInsets.all(AppDimensions.paddingSmall);
      case AppConstants.hc3:
        return const EdgeInsets.all(AppDimensions.paddingLarge);
      case AppConstants.hc5:
        return const EdgeInsets.all(AppDimensions.paddingMedium);
      case AppConstants.hc6:
        return const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingSmall,
          vertical: AppDimensions.spacing4,
        );
      case AppConstants.hc9:
        return const EdgeInsets.all(AppDimensions.paddingMedium);
      default:
        return const EdgeInsets.all(AppDimensions.paddingMedium);
    }
  }
}
