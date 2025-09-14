class CTAModel {
  final String text;
  final String? bgColor;
  final String? url;
  final String? textColor;
  final String? type;
  final bool? isCircular;
  final bool? isSecondary;
  final int? strokeWidth;

  CTAModel({
    required this.text,
    this.bgColor,
    this.url,
    this.textColor,
    this.type,
    this.isCircular,
    this.isSecondary,
    this.strokeWidth,
  });

  factory CTAModel.fromJson(Map<String, dynamic> json) {
    return CTAModel(
      text: json['text'] ?? '',
      bgColor: json['bg_color'],
      url: json['url'],
      textColor: json['text_color'],
      type: json['type'],
      isCircular: json['is_circular'],
      isSecondary: json['is_secondary'],
      strokeWidth: json['stroke_width'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'bg_color': bgColor,
      'url': url,
      'text_color': textColor,
      'type': type,
      'is_circular': isCircular,
      'is_secondary': isSecondary,
      'stroke_width': strokeWidth,
    };
  }

  bool get hasUrl => url != null && url!.isNotEmpty;

  @override
  String toString() {
    return 'CTAModel(text: $text, bgColor: $bgColor, url: $url)';
  }
}
