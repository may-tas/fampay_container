import 'formatted_text_model.dart';
import 'card_image_model.dart';
import 'gradient_model.dart';
import 'cta_model.dart';

class CardModel {
  final int? id;
  final String? name;
  final String? slug;
  final FormattedTextModel? formattedTitle;
  final String? title;
  final FormattedTextModel? formattedDescription;
  final String? description;
  final CardImageModel? icon;
  final String? url;
  final CardImageModel? bgImage;
  final String? bgColor;
  final GradientModel? bgGradient;
  final List<CTAModel> cta;
  final bool? isDisabled;
  final bool? isShareable;
  final bool? isInternal;
  final double? iconSize;

  CardModel({
    this.id,
    this.name,
    this.slug,
    this.formattedTitle,
    this.title,
    this.formattedDescription,
    this.description,
    this.icon,
    this.url,
    this.bgImage,
    this.bgColor,
    this.bgGradient,
    required this.cta,
    this.isDisabled,
    this.isShareable,
    this.isInternal,
    this.iconSize,
  });

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      formattedTitle: json['formatted_title'] != null
          ? FormattedTextModel.fromJson(json['formatted_title'])
          : null,
      title: json['title'],
      formattedDescription: json['formatted_description'] != null
          ? FormattedTextModel.fromJson(json['formatted_description'])
          : null,
      description: json['description'],
      icon: json['icon'] != null ? CardImageModel.fromJson(json['icon']) : null,
      url: json['url'],
      bgImage: json['bg_image'] != null
          ? CardImageModel.fromJson(json['bg_image'])
          : null,
      bgColor: json['bg_color'],
      bgGradient: json['bg_gradient'] != null
          ? GradientModel.fromJson(json['bg_gradient'])
          : null,
      cta:
          (json['cta'] as List<dynamic>?)
              ?.map((e) => CTAModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      isDisabled: json['is_disabled'],
      isShareable: json['is_shareable'],
      isInternal: json['is_internal'],
      iconSize: json['icon_size']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'formatted_title': formattedTitle?.toJson(),
      'title': title,
      'formatted_description': formattedDescription?.toJson(),
      'description': description,
      'icon': icon?.toJson(),
      'url': url,
      'bg_image': bgImage?.toJson(),
      'bg_color': bgColor,
      'bg_gradient': bgGradient?.toJson(),
      'cta': cta.map((e) => e.toJson()).toList(),
      'is_disabled': isDisabled,
      'is_shareable': isShareable,
      'is_internal': isInternal,
      'icon_size': iconSize,
    };
  }

  // Utility getters
  String get displayTitle => formattedTitle?.text ?? title ?? '';
  String get displayDescription =>
      formattedDescription?.text ?? description ?? '';
  bool get hasUrl => url != null && url!.isNotEmpty;
  bool get hasIcon => icon != null;
  bool get hasBgImage => bgImage != null;
  bool get hasBgColor => bgColor != null && bgColor!.isNotEmpty;
  bool get hasBgGradient => bgGradient != null && bgGradient!.colors.isNotEmpty;
  bool get hasCTA => cta.isNotEmpty;
  bool get enabled => !(isDisabled ?? false);

  @override
  String toString() {
    return 'CardModel(id: $id, name: $name, title: $displayTitle)';
  }
}
