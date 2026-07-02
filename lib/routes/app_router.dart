import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/di/injection.dart';
import '../core/constants/app_constants.dart';
import '../core/storage/secure_storage_service.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/schemes/presentation/pages/scheme_list_page.dart';
import '../features/schemes/presentation/pages/scheme_detail_page.dart';
import 'app_routes.dart';

GoRouter createRouter() {
  return GoRouter(
    initialLocation: AppRoutes.login,
    redirect: _globalRedirect,
    routes: [
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.schemes,
        name: 'schemes',
        builder: (context, state) => const SchemeListPage(),
      ),
      GoRoute(
        path: AppRoutes.schemeDetail,
        name: 'schemeDetail',
        builder: (context, state) {
          final schemeCode = state.pathParameters['schemeCode']!;
          final schemeName = state.extra as String? ?? '';
          return SchemeDetailPage(
            schemeCode: schemeCode,
            schemeName: schemeName,
          );
        },
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.error}'))),
  );
}

Future<String?> _globalRedirect(
  BuildContext context,
  GoRouterState state,
) async {
  final storage = sl<SecureStorageService>();
  final token = await storage.read(AppConstants.authTokenKey);
  final isLoggedIn = token != null && token.isNotEmpty;
  final isOnLogin = state.matchedLocation == AppRoutes.login;

  if (!isLoggedIn && !isOnLogin) return AppRoutes.login;
  if (isLoggedIn && isOnLogin) return AppRoutes.schemes;
  return null;
}
