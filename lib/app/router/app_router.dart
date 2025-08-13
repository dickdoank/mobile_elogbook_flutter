// import 'package:feature_based_mvvm_architecture/loading_screen.dart';
// import 'package:feature_based_mvvm_architecture/app/router/config/account_route.dart';
// import 'package:feature_based_mvvm_architecture/app/router/config/auth_route.dart';
// import 'package:feature_based_mvvm_architecture/app/router/config/cart_route.dart';
// import 'package:feature_based_mvvm_architecture/app/router/config/category_route.dart';
// import 'package:feature_based_mvvm_architecture/app/router/config/home_route.dart';
// import 'package:flutter/widgets.dart';
// import 'package:go_router/go_router.dart';

// class AppRouter {
//   static final GoRouter _router = GoRouter(
//     initialLocation: '/',
//     routes: [
//       // Initial Route !! Don't Change it!!
//       GoRoute(
//         path: '/',
//         builder: (context, state) => Loading(),
//       ),

//       ...AuthRouter.routes,
//       ...HomeRoute.routes,
//       ...ProductRoute.routes,
//       ...CartRoute.routes,
//       ...AccountRoute.routes,
//     ],
//   );

//   static GoRouter get router => _router;
// }

// goBack(BuildContext context) => context.pop();
// lib/app/router/app_router.dart

import 'package:go_router/go_router.dart';
import 'package:urolog/app/router/routes/assessment_konsulen_route.dart';
import 'package:urolog/app/router/routes/konsulen/mini_cex_konsulen_route.dart';
import 'package:urolog/app/router/routes/konsulen/notification_route.dart';
import 'package:urolog/app/router/routes/ppds/assessment_route.dart';
import 'package:urolog/app/router/routes/ppds/mini_cex_route.dart';
import 'package:urolog/app/router/routes/ppds/notification_route.dart';
import 'package:urolog/app/router/routes/research_route.dart';
import 'package:urolog/loading_screen.dart';
import 'package:urolog/utils/di.dart';

import 'config/navigation_service.dart';
import 'routes/account_route.dart';
import 'routes/auth_route.dart';
import 'routes/home_route.dart';

class AppRouter {
  static late final GoRouter _router;

  static void setupRouter() {
    final navService = locator<NavigationService>();

    _router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(path: '/', builder: (context, state) => Loading()),
        ...AuthRouter.routes,
        ...HomeRoute.routes,
        ...AccountRoute.routes,
        ...ResearchRoute.routes,
        ...AssessmentKonsulenRoute.routes,
        ...MiniCexKonsulenRoute.routes,
        ...NotificationKonsulenRoute.routes,
        ...NotificationRoute.routes,
        ...AssessmentRoute.routes,
        ...MiniCexRoute.routes,
      ],
    );

    navService.setRouter(_router);
  }

  static GoRouter get router => _router;
}

// goBack(BuildContext context) => context.pop();
