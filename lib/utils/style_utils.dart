import 'package:flutter/material.dart';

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
}
