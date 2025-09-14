import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/contextual_cards_controller.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_dimensions.dart';
import 'card_group_widget.dart';

class ContextualCardsContainer extends GetView<ContextualCardsController> {
  const ContextualCardsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.cardGroups.isEmpty) {
        return _buildEmptyState();
      }

      return _buildCardsList();
    });
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.paddingLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: AppDimensions.iconXLarge * 2,
              color: AppColors.textTertiary,
            ),
            SizedBox(height: AppDimensions.spacing16),
            Text(
              'No cards available',
              style: AppTextStyles.headlineSmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppDimensions.spacing8),
            Text(
              'Pull down to refresh and get the latest cards',
              style: TextStyle(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardsList() {
    // Proper vertical list implementation with CardGroupWidget
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(
        vertical: AppDimensions.paddingMedium,
      ),
      itemCount: controller.cardGroups.length,
      itemBuilder: (context, index) {
        final cardGroup = controller.cardGroups[index];
        return CardGroupWidget(cardGroup: cardGroup);
      },
    );
  }
}
