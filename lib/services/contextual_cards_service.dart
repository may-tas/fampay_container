import '../models/card_group_model.dart';
import '../models/card_model.dart';
import 'api_service.dart';
import 'storage_service.dart';
import '../constants/app_constants.dart';

class ContextualCardsService {
  // Fetch contextual cards from API
  static Future<List<CardGroupModel>> fetchContextualCards() async {
    try {
      final apiResponse = await ApiService.fetchContextualCards();

      // Extract card groups from all response objects
      List<CardGroupModel> allCardGroups = [];
      for (var response in apiResponse) {
        allCardGroups.addAll(response.hcGroups);
      }

      // Filter out dismissed and remind later cards
      return _filterCards(allCardGroups);
    } catch (e) {
      rethrow;
    }
  }

  // Filter cards based on user preferences (dismissed/remind later)
  static List<CardGroupModel> _filterCards(List<CardGroupModel> cardGroups) {
    final dismissedCards = getDismissedCards();
    final remindLaterCards = getRemindLaterCards();

    List<CardGroupModel> filteredGroups = [];

    for (var group in cardGroups) {
      List<CardModel> filteredCards = [];

      for (var card in group.cards) {
        final cardId = card.id?.toString() ?? card.slug ?? '';

        // Skip dismissed cards
        if (dismissedCards.contains(cardId)) {
          continue;
        }

        // Skip remind later cards (for now - in real app, check if it's time to show again)
        if (remindLaterCards.contains(cardId)) {
          continue;
        }

        filteredCards.add(card);
      }

      // Only include groups that have cards after filtering
      if (filteredCards.isNotEmpty) {
        filteredGroups.add(
          CardGroupModel(
            id: group.id,
            name: group.name,
            designType: group.designType,
            cardType: group.cardType,
            cards: filteredCards,
            isScrollable: group.isScrollable,
            height: group.height,
            isFullWidth: group.isFullWidth,
            slug: group.slug,
            level: group.level,
          ),
        );
      }
    }

    return filteredGroups;
  }

  // Dismiss a card permanently
  static Future<void> dismissCard(String cardId) async {
    await StorageService.init();
    final dismissedCards = getDismissedCards();

    if (!dismissedCards.contains(cardId)) {
      dismissedCards.add(cardId);
      await StorageService.setStringList(
        AppConstants.dismissedCardsKey,
        dismissedCards,
      );
    }
  }

  // Set card for remind later
  static Future<void> remindLaterCard(String cardId) async {
    await StorageService.init();
    final remindLaterCards = getRemindLaterCards();

    if (!remindLaterCards.contains(cardId)) {
      remindLaterCards.add(cardId);
      await StorageService.setStringList(
        AppConstants.remindLaterCardsKey,
        remindLaterCards,
      );
    }
  }

  // Get dismissed cards from storage
  static List<String> getDismissedCards() {
    return StorageService.getStringList(AppConstants.dismissedCardsKey) ?? [];
  }

  // Get remind later cards from storage
  static List<String> getRemindLaterCards() {
    return StorageService.getStringList(AppConstants.remindLaterCardsKey) ?? [];
  }

  // Clear all dismissed cards (for testing/reset purposes)
  static Future<void> clearDismissedCards() async {
    await StorageService.remove(AppConstants.dismissedCardsKey);
  }

  // Clear all remind later cards (for testing/reset purposes)
  static Future<void> clearRemindLaterCards() async {
    await StorageService.remove(AppConstants.remindLaterCardsKey);
  }

  // Get card ID for storage operations
  static String getCardId(CardModel card) {
    return card.id?.toString() ?? card.slug ?? '${card.name}_${card.hashCode}';
  }
}
