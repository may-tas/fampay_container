import 'package:fampay_container/constants/app_constants.dart';
import 'package:flutter/material.dart';
import '../models/card_model.dart';
import 'cards/hc1_card_widget.dart';
import 'cards/hc3_card_widget.dart';
import 'cards/hc5_card_widget.dart';
import 'cards/hc6_card_widget.dart';
import 'cards/hc9_card_widget.dart';

abstract class CardWidget extends StatelessWidget {
  final CardModel card;
  final double? groupHeight;

  const CardWidget({super.key, required this.card, this.groupHeight});

  // Factory method to create appropriate card widget based on design type
  static Widget create({
    required CardModel card,
    required String designType,
    double? groupHeight,
  }) {
    switch (designType.toUpperCase()) {
      case AppConstants.hc1:
        return HC1CardWidget(card: card, groupHeight: groupHeight);
      case AppConstants.hc3:
        return HC3CardWidget(card: card, groupHeight: groupHeight);
      case AppConstants.hc5:
        return HC5CardWidget(card: card, groupHeight: groupHeight);
      case AppConstants.hc6:
        return HC6CardWidget(card: card, groupHeight: groupHeight);
      case AppConstants.hc9:
        return HC9CardWidget(card: card, groupHeight: groupHeight);
      default:
        return _UnsupportedCardWidget(card: card, designType: designType);
    }
  }
}

// Fallback widget for unsupported card types
class _UnsupportedCardWidget extends CardWidget {
  final String designType;

  const _UnsupportedCardWidget({required super.card, required this.designType});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey),
      ),
      child: Center(
        child: Text(
          'Unsupported Card Type: $designType',
          style: const TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
