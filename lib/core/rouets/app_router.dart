import 'package:ebook/core/rouets/router_list.dart';
import 'package:ebook/features/admin_dashboard/ui/admin_dashboard_view.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/ui/views/sign_up_view.dart';
import '../../features/super_admin/ui/super_admin_dashboard_view.dart';








abstract class AppRouter {
  // Global navigator key for routing (used by TokenInterceptor on logout)
  static final GlobalKey<NavigatorState> navigatorKey =
  GlobalKey<NavigatorState>();

  // Hold a single GoRouter instance to preserve state across rebuilds/hot reload
  static GoRouter? _router;

  static GoRouter getRouter({
    required bool isNotFirstLogin,
    required String token,
  }) {
    // Return existing instance if already initialized
    if (_router != null) return _router!;

    _router = GoRouter(
      navigatorKey: navigatorKey,
      initialLocation: SignUpView.routeName,
      routes: RoutesList.all,
    );

    return _router!;
  }

/*
  static String getInitialLocation(bool isNotFirstLogin, String token) {
    debugPrint('isNotFirstLogin: $isNotFirstLogin, token: ${token.isNotEmpty}');
    if (!isNotFirstLogin) {
      return OnboardingView.routeName;
        //OnboardingView.routeName;
    } else if (token.isNotEmpty) {
      return '';
        //BottomNavBarView.routeName;
    } else {
      return '';
        //LoginView.routeName;
    }
  }
  */
}
