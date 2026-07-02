class AppConstants {
  AppConstants._();

  static const String baseUrl = 'https://api.mfapi.in';
  static const String mfListEndpoint = '/mf';
  static const String mfDetailEndpoint = '/mf/';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  static const String authTokenKey = 'auth_token';
  static const String themeModeKey = 'theme_mode';

  // Dummy token used on successful login
  static const String dummyAuthToken = 'mfb_dummy_token_2024';

  static const double minInvestAmount = 100.0;

  /// Number of schemes loaded per page.
  static const int schemesPageSize = 20;
}
