import 'card_group_model.dart';
import 'formatted_text_model.dart';

class ApiResponseModel {
  final int? id;
  final String? slug;
  final String? title;
  final FormattedTextModel? formattedTitle;
  final String? description;
  final FormattedTextModel? formattedDescription;
  final dynamic assets;
  final List<CardGroupModel> hcGroups;

  ApiResponseModel({
    this.id,
    this.slug,
    this.title,
    this.formattedTitle,
    this.description,
    this.formattedDescription,
    this.assets,
    required this.hcGroups,
  });

  factory ApiResponseModel.fromJson(Map<String, dynamic> json) {
    return ApiResponseModel(
      id: json['id'],
      slug: json['slug'],
      title: json['title'],
      formattedTitle: json['formatted_title'] != null
          ? FormattedTextModel.fromJson(json['formatted_title'])
          : null,
      description: json['description'],
      formattedDescription: json['formatted_description'] != null
          ? FormattedTextModel.fromJson(json['formatted_description'])
          : null,
      assets: json['assets'],
      hcGroups:
          (json['hc_groups'] as List<dynamic>?)
              ?.map((e) => CardGroupModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'slug': slug,
      'title': title,
      'formatted_title': formattedTitle?.toJson(),
      'description': description,
      'formatted_description': formattedDescription?.toJson(),
      'assets': assets,
      'hc_groups': hcGroups.map((e) => e.toJson()).toList(),
    };
  }

  // Utility getters
  bool get hasCardGroups => hcGroups.isNotEmpty;
  int get cardGroupCount => hcGroups.length;

  // Get all cards across all groups
  List<CardGroupModel> get allCardGroups => hcGroups;

  // Filter groups by design type
  List<CardGroupModel> getCardGroupsByType(String designType) {
    return hcGroups.where((group) => group.designType == designType).toList();
  }

  @override
  String toString() {
    return 'ApiResponseModel(id: $id, slug: $slug, hcGroups: ${hcGroups.length})';
  }
}
