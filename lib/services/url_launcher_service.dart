import 'dart:developer';

import 'package:url_launcher/url_launcher.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';

class UrlLauncherService {
  // Launch URL in external browser
  static Future<void> launchURL(String url) async {
    if (url.isEmpty) return;

    // Add haptic feedback for better UX
    HapticFeedback.lightImpact();

    try {
      final Uri uri = Uri.parse(url);

      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      log('Error launching URL: ${e.toString()}');
      _showError('Error launching URL: Please try again later.');
    }
  }

  // Show error message
  static void _showError(String message) {
    Get.snackbar('Error', message, snackPosition: SnackPosition.BOTTOM);
  }
}
