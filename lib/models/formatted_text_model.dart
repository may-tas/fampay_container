import 'entity_model.dart';

class FormattedTextModel {
  final String text;
  final String? align;
  final List<EntityModel> entities;

  FormattedTextModel({required this.text, this.align, required this.entities});

  factory FormattedTextModel.fromJson(Map<String, dynamic> json) {
    return FormattedTextModel(
      text: json['text'] ?? '',
      align: json['align'],
      entities:
          (json['entities'] as List<dynamic>?)
              ?.map((e) => EntityModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'align': align,
      'entities': entities.map((e) => e.toJson()).toList(),
    };
  }

  @override
  String toString() {
    return 'FormattedTextModel(text: $text, align: $align, entities: ${entities.length})';
  }
}
