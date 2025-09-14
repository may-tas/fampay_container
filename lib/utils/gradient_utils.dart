import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/gradient_model.dart';

class GradientUtils {
  GradientUtils._();

  /// Converts an angle in degrees to Flutter gradient alignment
  /// API typically sends angles where:
  /// - 0° = right (3 o'clock)
  /// - 90° = bottom (6 o'clock)
  /// - 180° = left (9 o'clock)
  /// - 270° = top (12 o'clock)
  static LinearGradient createLinearGradient({
    required List<String> colors,
    double angle = 0,
    List<double>? stops,
  }) {
    final gradientColors = colors
        .map((colorString) => _parseColor(colorString))
        .toList();

    final alignment = _angleToAlignment(angle);

    return LinearGradient(
      begin: alignment.begin,
      end: alignment.end,
      colors: gradientColors,
      stops: stops,
    );
  }

  /// Creates gradient from GradientModel
  static LinearGradient fromGradientModel(
    GradientModel gradient, {
    List<double>? stops,
  }) {
    return createLinearGradient(
      colors: gradient.colors,
      angle: gradient.gradientAngle,
      stops: stops,
    );
  }

  /// Converts angle to begin/end alignment pair
  static GradientAlignment _angleToAlignment(double angle) {
    // Normalize angle to 0-360 range
    double normalizedAngle = angle % 360;
    if (normalizedAngle < 0) normalizedAngle += 360;

    // Convert angle to radians
    double radians = normalizedAngle * math.pi / 180;

    // Calculate alignment coordinates
    // Flutter uses -1 to 1 coordinate system
    double x = math.cos(radians);
    double y = math.sin(radians);

    // Create begin and end alignments
    // Begin is opposite direction from the angle
    Alignment begin = Alignment(-x, -y);
    Alignment end = Alignment(x, y);

    return GradientAlignment(begin: begin, end: end);
  }

  /// Parse color string to Color object
  static Color _parseColor(String colorString) {
    try {
      return AppColors.fromHex(colorString);
    } catch (e) {
      return AppColors.primary; // Fallback color
    }
  }

  /// Create radial gradient (for future use)
  static RadialGradient createRadialGradient({
    required List<String> colors,
    Alignment center = Alignment.center,
    double radius = 0.5,
    List<double>? stops,
  }) {
    final gradientColors = colors
        .map((colorString) => _parseColor(colorString))
        .toList();

    return RadialGradient(
      center: center,
      radius: radius,
      colors: gradientColors,
      stops: stops,
    );
  }

  /// Create sweep gradient (for future use)
  static SweepGradient createSweepGradient({
    required List<String> colors,
    Alignment center = Alignment.center,
    double startAngle = 0.0,
    double endAngle = math.pi * 2,
    List<double>? stops,
  }) {
    final gradientColors = colors
        .map((colorString) => _parseColor(colorString))
        .toList();

    return SweepGradient(
      center: center,
      startAngle: startAngle,
      endAngle: endAngle,
      colors: gradientColors,
      stops: stops,
    );
  }
}

class GradientAlignment {
  final Alignment begin;
  final Alignment end;

  const GradientAlignment({required this.begin, required this.end});
}
