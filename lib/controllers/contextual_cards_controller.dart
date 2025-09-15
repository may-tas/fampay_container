import 'dart:developer';

import 'package:get/get.dart';
import '../models/card_group_model.dart';
import '../services/contextual_cards_service.dart';
import '../constants/app_constants.dart';

class ContextualCardsController extends GetxController {
  // Observable variables for state management
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;
  final RxList<CardGroupModel> cardGroups = <CardGroupModel>[].obs;

  // Custom API URL support for plug-and-play usage
  // Note: Currently uses default API, but can be extended for custom URLs
  String? _customApiUrl;

  /// Set a custom API URL for this controller instance
  /// Note: Implementation can be extended to use this URL in service calls
  void setCustomApiUrl(String apiUrl) {
    _customApiUrl = apiUrl;
    // TODO: Pass custom URL to service layer when implemented
    log(
      'Custom API URL set: $_customApiUrl (currently using default endpoint)',
    );
  }

  @override
  void onInit() {
    super.onInit();
    // Initialize service on app start and then load cards
    initializeAndLoadCards();
  }

  // Initialize service and load cards (only called on app start)
  Future<void> initializeAndLoadCards() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      // Initialize service - this clears remind later cards on app start
      await ContextualCardsService.initialize();

      // Now load cards
      final fetchedCardGroups =
          await ContextualCardsService.fetchContextualCards();
      cardGroups.value = fetchedCardGroups;

      // Log success
      log(
        'Successfully initialized and loaded ${fetchedCardGroups.length} card groups',
      );
    } catch (e) {
      hasError.value = true;
      log('Error in initializeAndLoadCards: ${e.toString()}');

      if (e.toString().contains('ApiException')) {
        // Extract the actual error message from ApiException
        final parts = e.toString().split(': ');
        if (parts.length > 1) {
          errorMessage.value = parts.sublist(1).join(': ');
        } else {
          errorMessage.value = AppConstants.serverErrorMessage;
        }
      } else {
        errorMessage.value = AppConstants.networkErrorMessage;
      }

      // Show error snackbar with more specific message
      Get.snackbar(
        'Error Loading Cards',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Load cards without initialization (used for refresh)
  Future<void> loadCards() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      // Don't call initialize here - this preserves remind later cards during refresh
      final fetchedCardGroups =
          await ContextualCardsService.fetchContextualCards();
      cardGroups.value = fetchedCardGroups;

      // Log success
      log('Successfully refreshed ${fetchedCardGroups.length} card groups');
      Get.snackbar(
        'Success',
        AppConstants.refreshSuccessMessage,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      hasError.value = true;
      log('Error in loadCards: ${e.toString()}');

      if (e.toString().contains('ApiException')) {
        // Extract the actual error message from ApiException
        final parts = e.toString().split(': ');
        if (parts.length > 1) {
          errorMessage.value = parts.sublist(1).join(': ');
        } else {
          errorMessage.value = AppConstants.serverErrorMessage;
        }
      } else {
        errorMessage.value = AppConstants.networkErrorMessage;
      }

      // Show error snackbar
      Get.snackbar(
        'Error Loading Cards',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void refreshCards() {
    // Refresh functionality
    loadCards();
  }

  Future<void> dismissCard(String cardId) async {
    try {
      await ContextualCardsService.dismissCard(cardId);

      // Remove the card from current display
      _removeCardFromGroups(cardId);

      // Show success message
      Get.snackbar(
        'Success',
        AppConstants.cardDismissedMessage,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to dismiss card',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> remindLaterCard(String cardId) async {
    try {
      await ContextualCardsService.remindLaterCard(cardId);

      // Remove the card from current display
      _removeCardFromGroups(cardId);

      // Show success message
      Get.snackbar(
        'Success',
        AppConstants.cardReminderSetMessage,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to set reminder',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Helper method to remove card from current display
  void _removeCardFromGroups(String cardId) {
    List<CardGroupModel> updatedGroups = [];

    for (var group in cardGroups) {
      var filteredCards = group.cards.where((card) {
        final currentCardId = ContextualCardsService.getCardId(card);
        return currentCardId != cardId;
      }).toList();

      // Only add groups that still have cards
      if (filteredCards.isNotEmpty) {
        updatedGroups.add(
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

    cardGroups.value = updatedGroups;
  }
}
