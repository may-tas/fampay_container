import 'package:flutter/material.dart';
import '../models/card_group_model.dart';
import '../constants/app_dimensions.dart';
import '../utils/scroll_behavior_utils.dart';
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
      margin: const EdgeInsets.only(bottom: AppDimensions.spacing16),
      child: _buildCardGroupContent(),
    );
  }

  Widget _buildCardGroupContent() {
    // Handle HC9 special case (dynamic width cards - always scrollable)
    if (cardGroup.isHC9) {
      return _buildHC9CardGroup();
    }

    // For other card types: HC1, HC3, HC5, HC6
    // Check is_scrollable only when there are multiple cards
    if (cardGroup.cards.length > 1 && cardGroup.isScrollable) {
      return _buildScrollableCardGroup();
    }

    // Handle non-scrollable card groups (full width distribution)
    return _buildNonScrollableCardGroup();
  }

  Widget _buildScrollableCardGroup() {
    return SizedBox(
      height: _getCardGroupHeight(),
      child: ScrollConfiguration(
        behavior: CardScrollBehavior(),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMedium,
          ),
          physics: const CardScrollPhysics(),
          itemCount: cardGroup.cards.length,
          separatorBuilder: (context, index) =>
              const SizedBox(width: AppDimensions.spacing12),
          itemBuilder: (context, index) {
            final card = cardGroup.cards[index];

            return SizedBox(
              width: _getScrollableCardWidth(card, index),
              child: CardWidget.create(
                card: card,
                designType: cardGroup.designType,
                groupHeight: _getCardGroupHeight(),
              ),
            );
          },
        ),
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

    // Multiple cards in non-scrollable group - equal width distribution
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium,
      ),
      child: Row(children: _buildNonScrollableCardList()),
    );
  }

  List<Widget> _buildNonScrollableCardList() {
    List<Widget> cardWidgets = [];

    for (int index = 0; index < cardGroup.cards.length; index++) {
      var card = cardGroup.cards[index];

      cardWidgets.add(
        Expanded(
          child: CardWidget.create(
            card: card,
            designType: cardGroup.designType,
            groupHeight: _getCardGroupHeight(),
          ),
        ),
      );

      // Add spacing between cards (but not after the last one)
      if (index < cardGroup.cards.length - 1) {
        cardWidgets.add(const SizedBox(width: AppDimensions.spacing12));
      }
    }

    return cardWidgets;
  }

  Widget _buildHC9CardGroup() {
    // HC9 cards have dynamic width based on aspect ratio
    return SizedBox(
      height: cardGroup.groupHeight,
      child: ScrollConfiguration(
        behavior: CardScrollBehavior(),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMedium,
          ),
          physics: const CardScrollPhysics(),
          itemCount: cardGroup.cards.length,
          separatorBuilder: (context, index) =>
              const SizedBox(width: AppDimensions.spacing12),
          itemBuilder: (context, index) {
            var card = cardGroup.cards[index];
            double cardWidth = _calculateHC9CardWidth(card);

            return SizedBox(
              width: cardWidth,
              child: CardWidget.create(
                card: card,
                designType: cardGroup.designType,
                groupHeight: cardGroup.groupHeight,
              ),
            );
          },
        ),
      ),
    );
  }

  double _getCardGroupHeight() {
    // For HC5, height is dynamic based on content
    if (cardGroup.designType == 'HC5') {
      // Use provided height if available, otherwise calculate based on content
      return cardGroup.height ?? _calculateHC5DynamicHeight();
    }

    // Return the height specified in the card group, or default based on design type
    if (cardGroup.height != null) {
      return cardGroup.height!;
    }

    // Default fixed heights for other design types
    switch (cardGroup.designType) {
      case 'HC1':
        return 64.0; // Fixed height
      case 'HC3':
        return 600.0; // Fixed height
      case 'HC6':
        return 32.0; // Fixed height
      case 'HC9':
        return 195.0; // Fixed height
      default:
        return 100.0;
    }
  }

  double _calculateHC5DynamicHeight() {
    // For HC5 cards, calculate dynamic height based on content
    // This is a simplified calculation - in practice, you might measure text/image content
    return 200.0; // Base height, could be enhanced with content measurement
  }

  double _getScrollableCardWidth(dynamic card, int index) {
    // For HC9, use dynamic width calculation
    if (cardGroup.isHC9) {
      return _calculateHC9CardWidth(card);
    }

    // For other scrollable card types (HC1, HC3, HC5, HC6)
    // These are full-width when not scrolling, but have fixed widths when scrolling
    switch (cardGroup.designType) {
      case 'HC1':
        // Small display cards: compact for efficiency
        return 140.0;
      case 'HC3':
        // Big display cards: wide but scrollable
        return 320.0;
      case 'HC5':
        // Image cards: medium width for good aspect ratio
        return 180.0;
      case 'HC6':
        // Small arrow cards: very compact
        return 100.0;
      default:
        // Default width for unknown types
        return 160.0;
    }
  }

  double _calculateHC9CardWidth(dynamic card) {
    final groupHeight = cardGroup.groupHeight;

    // Primary: Use background image aspect ratio
    if (card.bgImage?.aspectRatio != null) {
      final aspectRatio = card.bgImage!.aspectRatio!;
      // Ensure reasonable bounds for aspect ratio
      final clampedAspectRatio = aspectRatio.clamp(0.5, 2.0);
      return groupHeight * clampedAspectRatio;
    }

    // Secondary: Use icon aspect ratio if available
    if (card.icon?.aspectRatio != null) {
      final aspectRatio = card.icon!.aspectRatio!;
      final clampedAspectRatio = aspectRatio.clamp(0.5, 2.0);
      return groupHeight * clampedAspectRatio;
    }

    // Tertiary: Calculate based on content
    if (card.displayTitle.isNotEmpty) {
      // Estimate width based on title length
      final titleLength = card.displayTitle.length;
      if (titleLength > 20) return 180.0; // Wide for long titles
      if (titleLength > 10) return 150.0; // Medium for medium titles
      return 120.0; // Narrow for short titles
    }

    // Fallback: Use standard aspect ratio
    return groupHeight * 0.75; // 3:4 aspect ratio default
  }
}
