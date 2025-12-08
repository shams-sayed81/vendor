
import 'package:ebook/features/auth/ui/views/login_view.dart';
import 'package:ebook/features/auth/ui/views/sign_up_view.dart';
import 'package:go_router/go_router.dart';

import '../../features/onboarding/ui/views/onboarding_page_view.dart';
import '../../splash.dart';

class RoutesList {
  static final List<RouteBase> all = [
  //toDo Splash-----------------------------------------------------
  GoRoute(
  path: AnimatedSplash.routeName,
  builder: (context, state) => const AnimatedSplash(),
  ),

    //toDo Onboarding-----------------------------------------------------
    GoRoute(
      path: OnboardingView.routeName,
      builder: (context, state) => const OnboardingView(),
    ),

    //toDo auth-----------------------------------------------------
    GoRoute(
      path: LoginView.routeName,
      builder: (context, state) => const LoginView(),
    ),

    GoRoute(
      path: SignUpView.routeName,
      builder: (context, state) => const SignUpView(),
    ),
  ];

}