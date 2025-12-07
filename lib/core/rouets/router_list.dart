
import 'package:go_router/go_router.dart';

import '../../splash.dart';

class RoutesList {
  static final List<RouteBase> all = [
  //toDo Splash-----------------------------------------------------
  GoRoute(
  path: AnimatedSplash.routeName,
  builder: (context, state) => const AnimatedSplash(),
  ),

    //toDo Onboarding-----------------------------------------------------

  ];

}