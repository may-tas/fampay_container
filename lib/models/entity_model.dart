class EntityModel {
  final String text;
  final String? color;
  final String? url;
  final String? fontStyle;
  final String? fontFamily;
  final double? fontSize;
  final String? type;

  EntityModel({
    required this.text,
    this.color,
    this.url,
    this.fontStyle,
    this.fontFamily,
    this.fontSize,
    this.type,
  });

  factory EntityModel.fromJson(Map<String, dynamic> json) {
    return EntityModel(
      text: json['text'] ?? '',
      color: json['color'],
      url: json['url'],
      fontStyle: json['font_style'],
      fontFamily: json['font_family'],
      fontSize: json['font_size']?.toDouble(),
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'color': color,
      'url': url,
      'font_style': fontStyle,
      'font_family': fontFamily,
      'font_size': fontSize,
      'type': type,
    };
  }

  @override
  String toString() {
    return 'EntityModel(text: $text, color: $color, url: $url, fontStyle: $fontStyle)';
  }
}
