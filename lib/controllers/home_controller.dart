import 'package:get/get.dart';

import '../routes/app_pages.dart';

class HomeController extends GetxController {
  // Observable variables
  final RxString title = 'FamPay Container Demo'.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
    // Called when controller is removed from memory
  }

  // Methods
  void navigateToContextualCards() {
    Get.toNamed(Routes.contextualCards);
  }
}
