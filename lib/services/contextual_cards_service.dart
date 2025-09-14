import 'dart:developer';

import '../models/card_group_model.dart';
import '../models/card_model.dart';
import 'api_service.dart';
import 'storage_service.dart';
import '../constants/app_constants.dart';

class ContextualCardsService {
  static bool _hasInitialized = false;

  // Initialize service - call this only on app start
  static Future<void> initialize() async {
    if (!_hasInitialized) {
      await _clearRemindLaterCardsOnAppStart();
      _hasInitialized = true;
      log("ContextualCardsService initialized - remind later cards cleared");
    }
  }

  // Fetch contextual cards from API
  static Future<List<CardGroupModel>> fetchContextualCards() async {
    log("Fetching contextual cards from API...");
    try {
      final apiResponse = await ApiService.fetchContextualCards();
      log("Successfully received ${apiResponse.length} API response objects");

      // Extract card groups from all response objects
      List<CardGroupModel> allCardGroups = [];
      for (int i = 0; i < apiResponse.length; i++) {
        final response = apiResponse[i];
        if (response.hcGroups.isNotEmpty) {
          log("Processing response $i: ${response.hcGroups.length} groups");
          allCardGroups.addAll(response.hcGroups);
        } else {
          log("Response $i has no card groups, skipping");
        }
      }

      if (allCardGroups.isEmpty) {
        log("Warning: No card groups found in API response");
        return [];
      }

      log("Extracted ${allCardGroups.length} card groups from API");

      // Filter out dismissed and remind later cards
      final filteredGroups = await _filterCards(allCardGroups);
      log("After filtering: ${filteredGroups.length} card groups remaining");

      return filteredGroups;
    } catch (e) {
      log("Error fetching contextual cards: ${e.toString()}");
      rethrow;
    }
  }

  // Filter cards based on user preferences (dismissed/remind later)
  static Future<List<CardGroupModel>> _filterCards(
    List<CardGroupModel> cardGroups,
  ) async {
    final dismissedCards = getDismissedCards();
    final remindLaterCards = getRemindLaterCards();

    List<CardGroupModel> filteredGroups = [];

    for (var group in cardGroups) {
      List<CardModel> filteredCards = [];

      for (var card in group.cards) {
        final cardId = card.id?.toString() ?? card.slug ?? '';

        // Skip dismissed cards (these are permanently hidden)
        if (dismissedCards.contains(cardId)) {
          continue;
        }

        // Skip remind later cards only if service hasn't been initialized
        // (they will be cleared on app start via initialize() method)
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

  // Clear remind later cards on app start so they show again
  static Future<void> _clearRemindLaterCardsOnAppStart() async {
    final remindLaterCards = getRemindLaterCards();
    if (remindLaterCards.isNotEmpty) {
      log(
        "Clearing ${remindLaterCards.length} remind later cards on app start",
      );
      await clearRemindLaterCards();
    }
  }

  // Clear all remind later cards
  static Future<void> clearRemindLaterCards() async {
    await StorageService.remove(AppConstants.remindLaterCardsKey);
  }

  // Get card ID for storage operations
  static String getCardId(CardModel card) {
    return card.id?.toString() ?? card.slug ?? '${card.name}_${card.hashCode}';
  }
}
