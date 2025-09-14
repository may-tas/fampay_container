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

  @override
  void onInit() {
    super.onInit();
    // Initialize controller
    loadCards();
  }

  @override
  void onClose() {
    super.onClose();
    // Called when controller is removed from memory
  }

  // Methods
  Future<void> loadCards() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      final fetchedCardGroups =
          await ContextualCardsService.fetchContextualCards();
      cardGroups.value = fetchedCardGroups;
    } catch (e) {
      hasError.value = true;
      if (e.toString().contains('ApiException')) {
        errorMessage.value = e.toString().split(': ').last;
      } else {
        errorMessage.value = AppConstants.networkErrorMessage;
      }

      // Show error snackbar
      Get.snackbar(
        'Error',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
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
