import 'package:fampay_container/constants/app_constants.dart';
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
      child: _buildCardGroupContent(context),
    );
  }

  Widget _buildCardGroupContent(BuildContext context) {
    // Handle HC9 special case (dynamic width cards - always scrollable)
    if (cardGroup.isHC9) {
      return _buildHC9CardGroup();
    }

    // For HC5 cards, we need to handle dynamic height based on aspect ratio
    if (cardGroup.designType == AppConstants.hc5) {
      return _buildHC5CardGroup(context);
    }

    // For other card types: HC1, HC3, HC6
    // Check is_scrollable only when there are multiple cards
    if (cardGroup.cards.length > 1 && cardGroup.isScrollable) {
      return _buildScrollableCardGroup(context);
    }

    // Handle non-scrollable card groups (full width distribution)
    return _buildNonScrollableCardGroup(context);
  }

  Widget _buildHC5CardGroup(BuildContext context) {
    // Calculate height based on the first card's background image aspect ratio
    double calculatedHeight = _calculateHC5Height(context);

    // For single cards or when API specifies is_full_width: true
    if (cardGroup.cards.length == 1 || cardGroup.isFullWidth == true) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMedium,
        ),
        child: SizedBox(
          height: calculatedHeight,
          child: CardWidget.create(
            card: cardGroup.cards.first,
            designType: cardGroup.designType,
            groupHeight: calculatedHeight,
          ),
        ),
      );
    }

    // Multiple HC5 cards - scrollable or non-scrollable based on is_scrollable
    if (cardGroup.isScrollable) {
      return SizedBox(
        height: calculatedHeight,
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
                width: _getScrollableCardWidth(context, card, index),
                child: CardWidget.create(
                  card: card,
                  designType: cardGroup.designType,
                  groupHeight: calculatedHeight,
                ),
              );
            },
          ),
        ),
      );
    } else {
      // Non-scrollable multiple HC5 cards
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMedium,
        ),
        child: SizedBox(
          height: calculatedHeight,
          child: Row(children: _buildNonScrollableCardList(calculatedHeight)),
        ),
      );
    }
  }

  Widget _buildScrollableCardGroup(BuildContext context) {
    return SizedBox(
      height: _getCardGroupHeight(),
      child: ScrollConfiguration(
        behavior: CardScrollBehavior(),
        child: Builder(
          builder: (context) => ListView.separated(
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
                width: _getScrollableCardWidth(context, card, index),
                child: CardWidget.create(
                  card: card,
                  designType: cardGroup.designType,
                  groupHeight: _getCardGroupHeight(),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildNonScrollableCardGroup(BuildContext context) {
    // For single cards or when API specifies is_full_width: true
    if (cardGroup.cards.length == 1 || cardGroup.isFullWidth == true) {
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
      child: Row(children: _buildNonScrollableCardList(_getCardGroupHeight())),
    );
  }

  List<Widget> _buildNonScrollableCardList(double height) {
    List<Widget> cardWidgets = [];

    for (int index = 0; index < cardGroup.cards.length; index++) {
      var card = cardGroup.cards[index];

      cardWidgets.add(
        Expanded(
          child: CardWidget.create(
            card: card,
            designType: cardGroup.designType,
            groupHeight: height,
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

  double _calculateHC5Height(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final availableWidth = screenWidth - (AppDimensions.paddingMedium * 2);

    // If we have multiple cards and they're not full width, calculate width per card
    double cardWidth = availableWidth;
    if (cardGroup.cards.length > 1 && cardGroup.isFullWidth != true) {
      final spacingCount = cardGroup.cards.length - 1;
      final totalSpacing = spacingCount * AppDimensions.spacing12;
      cardWidth = (availableWidth - totalSpacing) / cardGroup.cards.length;
    }

    // Use the first card's background image aspect ratio to calculate height
    if (cardGroup.cards.isNotEmpty) {
      final firstCard = cardGroup.cards.first;
      if (firstCard.bgImage?.aspectRatio != null) {
        final aspectRatio = firstCard.bgImage!.aspectRatio!;
        // Height = Width / AspectRatio
        double calculatedHeight = cardWidth / aspectRatio;

        // Apply reasonable bounds
        calculatedHeight = calculatedHeight.clamp(120.0, 400.0);
        return calculatedHeight;
      }
    }

    // Use provided height if available
    if (cardGroup.height != null) {
      return cardGroup.height!;
    }

    // Default height for HC5
    return 200.0;
  }

  double _getCardGroupHeight() {
    // For HC5, use the dynamic height calculation
    if (cardGroup.designType == AppConstants.hc5) {
      // This shouldn't be called for HC5 anymore, but keep as fallback
      return cardGroup.height ?? 200;
    }

    // Return the height specified in the card group, or default based on design type
    if (cardGroup.height != null) {
      return cardGroup.height!;
    }

    // Default fixed heights for other design types
    switch (cardGroup.designType) {
      case AppConstants.hc1:
        return 64.0; // Fixed height
      case AppConstants.hc3:
        return 600.0; // Fixed height
      case AppConstants.hc6:
        return 64.0; // Fixed height
      case AppConstants.hc9:
        return 195.0; // Fixed height
      default:
        return 100.0;
    }
  }

  double _getScrollableCardWidth(
    BuildContext context,
    dynamic card,
    int index,
  ) {
    // For HC9, use dynamic width calculation
    if (cardGroup.isHC9) {
      return _calculateHC9CardWidth(card);
    }

    // For other scrollable card types, calculate based on screen size and content
    final screenWidth = MediaQuery.of(context).size.width;

    switch (cardGroup.designType) {
      case AppConstants.hc1:
        // Small display cards: calculate based on screen size
        return screenWidth * 0.70; // 70% of screen width
      case AppConstants.hc3:
        // Big display cards: wide but scrollable
        return screenWidth * 0.85; // 85% of screen width
      case AppConstants.hc5:
        // Image cards: medium width for good aspect ratio
        return screenWidth * 0.75; // 75% of screen width
      case AppConstants.hc6:
        // Small arrow cards: compact
        return screenWidth * 0.6; // 60% of screen width
      default:
        // Default width for unknown types
        return screenWidth * 0.5; // 50% of screen width as default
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
