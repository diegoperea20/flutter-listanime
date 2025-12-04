class AppConstants {
  // API Configuration
  static const String apiBaseUrl = 'https://listanime-umber.vercel.app/api';
  static const String listAnimesEndpoint = '/listanimes';
  static const String searchEndpoint = '/search';
  static const Duration apiTimeout = Duration(seconds: 10);

  // Pagination
  static const int itemsPerPage = 20;

  // Filter defaults
  static const double minValueDefault = 0.0;
  static const double maxValueDefault = 10.0;
  static const List<String> statuses = ['Finalizado', 'Activo'];

  // UI Constants
  static const double cardBorderRadius = 8.0;
  static const double inputBorderRadius = 8.0;
  static const double smallBorderRadius = 4.0;

  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 12.0;
  static const double paddingLarge = 20.0;
  static const double spacingSmall = 8.0;
  static const double spacingMedium = 12.0;
  static const double spacingLarge = 20.0;

  // Font sizes
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 20.0;
  static const double fontSizeTitle = 24.0;
  static const double fontSizeTitleLarge = 28.0;
  static const double fontSizeTitleXLarge = 32.0;

  // Image sizes
  static const double searchResultImageSize = 50.0;
  static const double detailImageHeight = 300.0;
}
