import 'package:get/get.dart';

import '../routes/app_pages.dart';

class HomeController extends GetxController {
  // Observable variables
  final RxString title = 'FamPay Container Demo'.obs;

  // Methods
  void navigateToContextualCards() {
    Get.toNamed(Routes.contextualCards);
  }
}
