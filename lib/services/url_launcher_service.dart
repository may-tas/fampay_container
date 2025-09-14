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

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        _showError('Could not launch URL: $url');
      }
    } catch (e) {
      _showError('Error launching URL: $e');
    }
  }

  // Launch URL with specific mode
  static Future<void> launchURLWithMode(String url, LaunchMode mode) async {
    if (url.isEmpty) return;

    HapticFeedback.lightImpact();

    try {
      final Uri uri = Uri.parse(url);

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: mode);
      } else {
        _showError('Could not launch URL: $url');
      }
    } catch (e) {
      _showError('Error launching URL: $e');
    }
  }

  // Validate URL format
  static bool isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }

  // Show error message
  static void _showError(String message) {
    Get.snackbar('Error', message, snackPosition: SnackPosition.BOTTOM);
  }

  // Launch email
  static Future<void> launchEmail(
    String email, {
    String? subject,
    String? body,
  }) async {
    String emailUrl = 'mailto:$email';
    if (subject != null || body != null) {
      emailUrl += '?';
      if (subject != null) {
        emailUrl += 'subject=${Uri.encodeComponent(subject)}';
      }
      if (body != null) {
        if (subject != null) emailUrl += '&';
        emailUrl += 'body=${Uri.encodeComponent(body)}';
      }
    }

    await launchURL(emailUrl);
  }

  // Launch phone
  static Future<void> launchPhone(String phoneNumber) async {
    await launchURL('tel:$phoneNumber');
  }

  // Launch SMS
  static Future<void> launchSMS(String phoneNumber, {String? message}) async {
    String smsUrl = 'sms:$phoneNumber';
    if (message != null) {
      smsUrl += '?body=${Uri.encodeComponent(message)}';
    }
    await launchURL(smsUrl);
  }
}
