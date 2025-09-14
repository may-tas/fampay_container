import 'package:flutter/material.dart';
import '../models/card_group_model.dart';
import '../constants/app_dimensions.dart';
import 'card_widget.dart';

class CardGroupWidget extends StatelessWidget {
  final CardGroupModel cardGroup;

  const CardGroupWidget({super.key, required this.cardGroup});

  @override
  Widget build(BuildContext context) {
    if (cardGroup.cards.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.marginMedium),
      child: _buildCardGroupContent(),
    );
  }

  Widget _buildCardGroupContent() {
    // Handle HC9 special case (dynamic width cards)
    if (cardGroup.isHC9) {
      return _buildHC9CardGroup();
    }

    // Handle scrollable card groups
    if (cardGroup.isScrollable && cardGroup.cards.length > 1) {
      return _buildScrollableCardGroup();
    }

    // Handle non-scrollable card groups
    return _buildNonScrollableCardGroup();
  }

  Widget _buildScrollableCardGroup() {
    return SizedBox(
      height: _getCardGroupHeight(),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMedium,
        ),
        itemCount: cardGroup.cards.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(
              right: index < cardGroup.cards.length - 1
                  ? AppDimensions.marginSmall
                  : 0,
            ),
            child: CardWidget.create(
              card: cardGroup.cards[index],
              designType: cardGroup.designType,
              groupHeight: _getCardGroupHeight(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNonScrollableCardGroup() {
    // For non-scrollable groups, distribute cards equally across width
    if (cardGroup.cards.length == 1) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMedium,
        ),
        child: CardWidget.create(
          card: cardGroup.cards.first,
          designType: cardGroup.designType,
          groupHeight: _getCardGroupHeight(),
        ),
      );
    }

    // Multiple cards in non-scrollable group
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium,
      ),
      child: Row(
        children: cardGroup.cards.asMap().entries.map((entry) {
          int index = entry.key;
          var card = entry.value;

          return Expanded(
            child: Container(
              margin: EdgeInsets.only(
                right: index < cardGroup.cards.length - 1
                    ? AppDimensions.marginSmall
                    : 0,
              ),
              child: CardWidget.create(
                card: card,
                designType: cardGroup.designType,
                groupHeight: _getCardGroupHeight(),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildHC9CardGroup() {
    // HC9 cards have dynamic width based on aspect ratio
    return SizedBox(
      height: cardGroup.groupHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMedium,
        ),
        itemCount: cardGroup.cards.length,
        itemBuilder: (context, index) {
          var card = cardGroup.cards[index];
          double cardWidth = _calculateHC9CardWidth(card);

          return Container(
            width: cardWidth,
            margin: EdgeInsets.only(
              right: index < cardGroup.cards.length - 1
                  ? AppDimensions.marginSmall
                  : 0,
            ),
            child: CardWidget.create(
              card: card,
              designType: cardGroup.designType,
              groupHeight: cardGroup.groupHeight,
            ),
          );
        },
      ),
    );
  }

  double _getCardGroupHeight() {
    // Return the height specified in the card group, or default based on design type
    if (cardGroup.height != null) {
      return cardGroup.height!;
    }

    // Default heights for different design types
    switch (cardGroup.designType) {
      case 'HC1':
        return 64.0;
      case 'HC3':
        return 600.0;
      case 'HC5':
        return 200.0;
      case 'HC6':
        return 32.0;
      case 'HC9':
        return 195.0;
      default:
        return 100.0;
    }
  }

  double _calculateHC9CardWidth(dynamic card) {
    // For HC9, width depends on the background image aspect ratio
    if (card.bgImage?.aspectRatio != null) {
      return cardGroup.groupHeight * card.bgImage!.aspectRatio!;
    }

    // Default width if no aspect ratio available
    return 150.0;
  }
}
