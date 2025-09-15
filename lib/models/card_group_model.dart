import 'package:fampay_container/constants/app_constants.dart';

import 'card_model.dart';

class CardGroupModel {
  final int? id;
  final String? name;
  final String designType;
  final int? cardType;
  final List<CardModel> cards;
  final bool isScrollable;
  final double? height;
  final bool? isFullWidth;
  final String? slug;
  final int? level;

  CardGroupModel({
    this.id,
    this.name,
    required this.designType,
    this.cardType,
    required this.cards,
    required this.isScrollable,
    this.height,
    this.isFullWidth,
    this.slug,
    this.level,
  });

  factory CardGroupModel.fromJson(Map<String, dynamic> json) {
    return CardGroupModel(
      id: json['id'],
      name: json['name'],
      designType: json['design_type'] ?? '',
      cardType: json['card_type'],
      cards:
          (json['cards'] as List<dynamic>?)
              ?.map((e) => CardModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      isScrollable: json['is_scrollable'] ?? false,
      height: json['height']?.toDouble(),
      isFullWidth: json['is_full_width'],
      slug: json['slug'],
      level: json['level'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'design_type': designType,
      'card_type': cardType,
      'cards': cards.map((e) => e.toJson()).toList(),
      'is_scrollable': isScrollable,
      'height': height,
      'is_full_width': isFullWidth,
      'slug': slug,
      'level': level,
    };
  }

  // Utility getters
  bool get isHC1 => designType == AppConstants.hc1;
  bool get isHC3 => designType == AppConstants.hc3;
  bool get isHC5 => designType == AppConstants.hc5;
  bool get isHC6 => designType == AppConstants.hc6;
  bool get isHC9 => designType == AppConstants.hc9;

  bool get hasCards => cards.isNotEmpty;
  int get cardCount => cards.length;
  double get groupHeight => height ?? 100.0;

  // Filter enabled cards
  List<CardModel> get enabledCards =>
      cards.where((card) => card.enabled).toList();

  @override
  String toString() {
    return 'CardGroupModel(id: $id, designType: $designType, cards: ${cards.length})';
  }
}
