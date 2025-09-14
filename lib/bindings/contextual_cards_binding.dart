import 'package:get/get.dart';
import '../controllers/contextual_cards_controller.dart';

class ContextualCardsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ContextualCardsController>(() => ContextualCardsController());
  }
}
