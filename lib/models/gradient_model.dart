class GradientModel {
  final List<String> colors;
  final double? angle;

  GradientModel({required this.colors, this.angle});

  factory GradientModel.fromJson(Map<String, dynamic> json) {
    return GradientModel(
      colors:
          (json['colors'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      angle: json['angle']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'colors': colors, 'angle': angle};
  }

  double get gradientAngle => angle ?? 0.0;

  @override
  String toString() {
    return 'GradientModel(colors: $colors, angle: $angle)';
  }
}
