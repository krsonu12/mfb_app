class AppRoutes {
  AppRoutes._();

  static const String login = '/login';
  static const String schemes = '/schemes';
  static const String schemeDetail = '/schemes/:schemeCode';

  static String schemeDetailPath(String schemeCode) => '/schemes/$schemeCode';
}
