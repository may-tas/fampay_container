import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/contextual_cards_controller.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_dimensions.dart';

class ContextualCardsContainer extends GetView<ContextualCardsController> {
  const ContextualCardsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.cardGroups.isEmpty) {
        return _buildEmptyState();
      }

      // TODO: Implement actual card list in Phase 4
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
    // Placeholder implementation - will be expanded in Phase 4
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
      itemCount: controller.cardGroups.length,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: AppDimensions.marginMedium),
          padding: const EdgeInsets.all(AppDimensions.paddingMedium),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: AppDimensions.shadowBlurRadius,
                spreadRadius: AppDimensions.shadowSpreadRadius,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            'Card Group $index - Implementation coming in Phase 4',
            style: AppTextStyles.bodyMedium,
          ),
        );
      },
    );
  }
}
