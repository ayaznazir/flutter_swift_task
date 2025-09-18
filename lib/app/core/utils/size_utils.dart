class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://api.escuelajs.co/api/v1';
  static const String productsEndpoint = '/products';
  static const String categoriesEndpoint = '/categories';
  
  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String themeKey = 'theme_mode';
  static const String favoritesKey = 'favorites';
  static const String onboardingKey = 'onboarding_completed';
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double cardElevation = 4.0;
  static const double largeImageSize = 200.0;
  static const double largeIcon = 32.0;
  static const double smallIcon = 16.0;
  static const double smallSpace = 8.0;
  static const double mediumSpace = 16.0;
  static const double minorSpace = 4.0;
  static const double smallRadius = 8.0;
  
  // Grid Configuration
  static const int crossAxisCount = 2;
  static const double childAspectRatio = 0.75;
  static const double crossAxisSpacing = 12.0;
  static const double mainAxisSpacing = 12.0;
  
  // Image Configuration
  static const String placeholderImage = 'https://via.placeholder.com/300x300?text=No+Image';
  static const Duration imageCacheDuration = Duration(days: 7);
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxNameLength = 50;
  static const int maxDescriptionLength = 500;
}
