class AppConstants {
  AppConstants._();

  // API Constants
  static const String baseUrl =
      'https://polyjuice.kong.fampay.co/mock/famapp/feed/home_section/';
  static const String apiEndpoint = '$baseUrl?slugs=famx-paypage';

  // SharedPreferences Keys
  static const String dismissedCardsKey = 'dismissed_cards';
  static const String remindLaterCardsKey = 'remind_later_cards';
  static const String lastRefreshKey = 'last_refresh_time';

  // Card Design Types
  static const String hc1 = 'HC1'; // Small Display Card
  static const String hc3 = 'HC3'; // Big Display Card
  static const String hc5 = 'HC5'; // Image Card
  static const String hc6 = 'HC6'; // Small Card with Arrow
  static const String hc9 = 'HC9'; // Dynamic Width Card

  // Network Timeouts
  static const int connectionTimeout = 30; // seconds
  static const int receiveTimeout = 30; // seconds

  // Animation Durations
  static const Duration animationDurationShort = Duration(milliseconds: 200);
  static const Duration animationDurationMedium = Duration(milliseconds: 300);
  static const Duration animationDurationLong = Duration(milliseconds: 500);

  // Slide Animation
  static const Duration slideAnimationDuration = Duration(milliseconds: 300);
  static const double slideOffset = 100.0;

  // Error Messages
  static const String networkErrorMessage =
      'Network error occurred. Please check your connection.';
  static const String serverErrorMessage =
      'Server error occurred. Please try again later.';
  static const String unknownErrorMessage =
      'An unknown error occurred. Please try again.';
  static const String noDataMessage = 'No data available.';

  // Success Messages
  static const String refreshSuccessMessage = 'Data refreshed successfully';
  static const String cardDismissedMessage = 'Card dismissed';
  static const String cardReminderSetMessage = 'Card set for remind later';
}
