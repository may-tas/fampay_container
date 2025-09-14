import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../models/formatted_text_model.dart';
import '../models/entity_model.dart';
import '../services/url_launcher_service.dart';

class FormattedTextWidget extends StatelessWidget {
  final FormattedTextModel formattedText;
  final TextStyle? baseStyle;
  final int? maxLines;
  final TextOverflow? overflow;

  const FormattedTextWidget({
    super.key,
    required this.formattedText,
    this.baseStyle,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    if (formattedText.entities.isEmpty) {
      return Text(
        formattedText.text,
        style: baseStyle ?? AppTextStyles.bodyMedium,
        textAlign: _getTextAlignment(),
        maxLines: maxLines,
        overflow: overflow ?? TextOverflow.clip,
      );
    }

    return RichText(
      textAlign: _getTextAlignment(),
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.clip,
      text: _buildTextSpan(),
    );
  }

  TextAlign _getTextAlignment() {
    switch (formattedText.align?.toLowerCase()) {
      case 'center':
        return TextAlign.center;
      case 'right':
        return TextAlign.right;
      case 'justify':
        return TextAlign.justify;
      case 'left':
      default:
        return TextAlign.left;
    }
  }

  TextSpan _buildTextSpan() {
    // Handle placeholder-based templates (like "{}\nwith action\n{}")
    if (formattedText.text.contains('{}')) {
      return _buildPlaceholderBasedTextSpan();
    }

    // Handle direct text matching (legacy format)
    return _buildDirectMatchTextSpan();
  }

  TextSpan _buildPlaceholderBasedTextSpan() {
    final List<TextSpan> spans = [];
    String template = formattedText.text;
    int entityIndex = 0;

    // Split by placeholders and replace with entities
    final parts = template.split('{}');

    for (int i = 0; i < parts.length; i++) {
      // Add the text part
      if (parts[i].isNotEmpty) {
        spans.add(
          TextSpan(
            text: parts[i],
            style: baseStyle ?? AppTextStyles.bodyMedium,
          ),
        );
      }

      // Add entity if available and not the last part
      if (i < parts.length - 1 && entityIndex < formattedText.entities.length) {
        final entity = formattedText.entities[entityIndex];
        spans.add(_buildEntitySpan(entity));
        entityIndex++;
      }
    }

    return TextSpan(children: spans);
  }

  TextSpan _buildDirectMatchTextSpan() {
    final List<TextSpan> spans = [];
    String remainingText = formattedText.text;
    int currentIndex = 0;

    // Sort entities by their position in the text
    final sortedEntities = List<EntityModel>.from(formattedText.entities);
    sortedEntities.sort((a, b) {
      int aIndex = remainingText.indexOf(a.text, currentIndex);
      int bIndex = remainingText.indexOf(b.text, currentIndex);
      return aIndex.compareTo(bIndex);
    });

    for (final entity in sortedEntities) {
      int entityIndex = remainingText.indexOf(entity.text, currentIndex);

      if (entityIndex == -1) continue;

      // Add text before entity if any
      if (entityIndex > currentIndex) {
        spans.add(
          TextSpan(
            text: remainingText.substring(currentIndex, entityIndex),
            style: baseStyle ?? AppTextStyles.bodyMedium,
          ),
        );
      }

      // Add entity span with styling and click handling
      spans.add(_buildEntitySpan(entity));

      currentIndex = entityIndex + entity.text.length;
    }

    // Add remaining text after all entities
    if (currentIndex < remainingText.length) {
      spans.add(
        TextSpan(
          text: remainingText.substring(currentIndex),
          style: baseStyle ?? AppTextStyles.bodyMedium,
        ),
      );
    }

    return TextSpan(children: spans);
  }

  TextSpan _buildEntitySpan(EntityModel entity) {
    final TextStyle entityStyle = _buildEntityStyle(entity);

    return TextSpan(
      text: entity.text,
      style: entityStyle,
      recognizer: entity.url != null && entity.url!.isNotEmpty
          ? (TapGestureRecognizer()..onTap = () => _handleEntityTap(entity))
          : null,
    );
  }

  TextStyle _buildEntityStyle(EntityModel entity) {
    TextStyle style = baseStyle ?? AppTextStyles.bodyMedium;

    // Apply color
    if (entity.color != null && entity.color!.isNotEmpty) {
      try {
        style = style.copyWith(color: AppColors.fromHex(entity.color!));
      } catch (e) {
        // Keep default color if parsing fails
      }
    }

    // Apply font size
    if (entity.fontSize != null && entity.fontSize! > 0) {
      style = style.copyWith(fontSize: entity.fontSize);
    }

    // Apply font style
    if (entity.fontStyle != null) {
      switch (entity.fontStyle!.toLowerCase()) {
        case 'italic':
          style = style.copyWith(fontStyle: FontStyle.italic);
          break;
        case 'underline':
          style = style.copyWith(decoration: TextDecoration.underline);
          break;
        case 'bold':
          style = style.copyWith(fontWeight: FontWeight.bold);
          break;
        case 'semi_bold':
          style = style.copyWith(fontWeight: FontWeight.w600);
          break;
      }
    }

    // Apply font family
    if (entity.fontFamily != null && entity.fontFamily!.isNotEmpty) {
      style = style.copyWith(fontFamily: entity.fontFamily);
    }

    // Make clickable text look clickable
    if (entity.url != null && entity.url!.isNotEmpty) {
      style = style.copyWith(
        color: style.color ?? AppColors.info,
        decoration: TextDecoration.underline,
      );
    }

    return style;
  }

  void _handleEntityTap(EntityModel entity) {
    if (entity.url != null && entity.url!.isNotEmpty) {
      UrlLauncherService.launchURL(entity.url!);
    }
  }
}
