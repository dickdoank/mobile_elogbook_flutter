import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/active_assessment_secreen.dart';
import 'package:urolog/features/konsulen/repository/view/epa_repository_konsulen/epa_repositori_k.dart';
import 'package:urolog/features/konsulen/repository/view/repository_konsulen.dart';
import 'package:urolog/features/konsulen/repository/view/resident/resident_repository.dart';
import 'package:urolog/features/konsulen/repository/view/teaching_staff.dart';
import 'package:urolog/features/konsulen/repository/view/teaching_staff_detail.dart';
import 'package:urolog/features/ppds/active_assessment/presentation/view/epa_active_assessment.dart';
import 'package:urolog/features/ppds/completed_assessment/presentation/view/completed_assessment.dart';
import 'package:urolog/features/ppds/dashboard_detail_card/presentation/view/dashboard_detail_card.dart';
import 'package:urolog/features/ppds/epa_assessment/presentation/view/epa_assessment_screen.dart';
import 'package:urolog/features/ppds/epa_procedure_log/presentation/view/epa_procedure_log.dart';
import 'package:urolog/features/ppds/expired_assessment/presentation/view/expired_assessment.dart';
import 'package:urolog/features/ppds/mini_cex/presentation/view/mini_cex_screen.dart';
import 'package:urolog/navigation_screen.dart';

import '../../../database/model/dashboard/dashboard_card_konsulen_detail_request_model.dart';
import '../../../features/konsulen/dashboard_detail_card_konsulen/presentation/detail_view_model/dashboard_detail_view_model_konsulen.dart';
import '../../../features/konsulen/dashboard_detail_card_konsulen/presentation/view/dashboard_detail_card_konsulen.dart';

class HomeRoute {
  static List<GoRoute> get routes {
    return [
      GoRoute(
        path: '/navigation',
        name: 'navigation', // Added name
        builder: (context, state) {
          final index = state.extra as int? ?? 0;
          return NavigationScreen(initialIndex: index);
        },
      ),

      GoRoute(
        path: '/miniex',
        name: 'miniex', // Added name
        builder: (context, state) {
          return MiniCexScreen();
        },
      ),

      GoRoute(
        path: '/epa_assessment',
        name: 'epa_assessment', // Added name
        builder: (context, state) {
          return EpaAssessmentScreen();
        },
      ),

      GoRoute(
        path: '/dashboard_detail_card',
        name: 'rdashboard_detail_card',
        builder: (context, state) {
          final setupId = state.extra as int;
          return DashboardDetailCardScreen(setupId: setupId);
        },
      ),
      GoRoute(
        path: '/epa_konsulen',
        name: 'epa_konsulen', // Added name
        builder: (context, state) {
          return ActiveAssessmentSecreen();
        },
      ),

      GoRoute(
        path: '/epa_procedure_log',
        name: 'epa_procedure_log', // Added name
        builder: (context, state) {
          return EpaProcedureLog();
        },
      ),

      GoRoute(
        path: '/epa_assessment_active',
        name: 'epa_assessment_active', // Added name
        builder: (context, state) {
          return EpaActiveAssessment();
        },
      ),

      GoRoute(
        path: '/completed_assessment',
        name: 'completed_assessment', // Added name
        builder: (context, state) {
          return CompletedAssessment();
        },
      ),

      GoRoute(
        path: '/expired_assessment',
        name: 'expired_assessment', // Added name
        builder: (context, state) {
          return ExpiredAssessment();
        },
      ),

      // GoRoute(
      //   path: '/repository',
      //   name: 'repository', // Added name
      //   builder: (context, state) {
      //     return Repository();
      //   },
      // ),

      //shidik tambahan
      GoRoute(
        path: '/repository_konsulen',
        name: 'repository_konsulen', // Added name
        builder: (context, state) {
          return RepositoryKonsulen();
        },
      ),

      GoRoute(
        path: '/teaching_staff',
        name: 'teaching_staff', // Added name
        builder: (context, state) {
          return TeachingStaff();
        },
      ),
      GoRoute(
        path: '/teaching_staff_detail',
        name: 'teaching_staff_detail', // Added name
        builder: (context, state) {
          return TeachingStaffDetail();
        },
      ),

      GoRoute(
        path: '/resident_repository',
        name: 'resident_repository', // Added name
        builder: (context, state) {
          return ResidentRepository();
        },
      ),
      GoRoute(
        path: '/epa_repository_konsulen',
        name: 'epa_repository_konsulen', // Added name
        builder: (context, state) {
          return EpaRepositoriK();
        },
      ),
      GoRoute(
        path: '/dashboard_detail_card_konsulen',
        name: 'dashboard_detail_card_konsulen',
        builder: (context, state) {
          final setupId = state.extra as int;
          return ChangeNotifierProvider(
            create: (_) => DashboardDetailCardViewModelKonsulen(
              request: DashboardCardKonsulenDetailRequestModel(
                setupId: setupId,
                showHistory: true,
                historySize: 10,
                filterHistoryId: 100,
              ), setupId: setupId,
            ),
            child: DashboardDetailCardScreenKonsulen(setupId: setupId),
          );
        },
      ),
    ];
  }
}

// goNavigation(BuildContext context) => context.go("/navigation");
// goNotification(BuildContext context) => context.pushNamed("notification");
// goProductDetails(BuildContext context, {dynamic productData}) =>
//     context.pushNamed("productDetails", extra: productData);
// goReview(BuildContext context) => context.pushNamed("review");
// goTrackOrder(BuildContext context) => context.pushNamed("trackOrder");
// goOrder(BuildContext context) => context.pushNamed("order");
// goSearch(BuildContext context) => context.pushNamed("search");
// goWishlist(BuildContext context) => context.pushNamed("wishlist");

// // goSeeAllProductList(BuildContext context,
// //         {List<Product>? products, String? title}) =>
// //     context.pushNamed("seeAllProductList", extra: products);
// // goSeeAllProductList(BuildContext context,
// //     {List<Product>? products, String? title}) {
// //   context.pushNamed(
// //     "seeAllProductList",
// //     extra: {
// //       'products': products,
// //       'title': title,
// //     },
// //   );
// // }
