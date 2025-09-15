import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/contextual_cards_controller.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../widgets/plug_play_widget/contextual_cards_widget.dart';

/// Demo screen showing how to use the plug-and-play ContextualCardsWidget
/// This serves as a complete example of integration
class ContextualCardsView extends GetView<ContextualCardsController> {
  const ContextualCardsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Contextual Cards Demo',
          style: AppTextStyles.titleLarge,
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: ContextualCardsWidget(
        // Using the existing controller from GetX
        controller: controller,

        // Enable refresh functionality
        enableRefresh: true,

        // Custom background color
        backgroundColor: AppColors.background,
      ),
    );
  }
}
