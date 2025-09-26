import 'package:go_router/go_router.dart';
import 'package:urolog/features/konsulen/dashboard_detail_card_konsulen/presentation/view/dashboard_detail_card_konsulen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/active_assessment_secreen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/epa_procedure_log_konsulen.dart';
import 'package:urolog/features/konsulen/repository/model/resident/resident_response_model_konsulen.dart';
import 'package:urolog/features/konsulen/repository/model/teaching_staff_response_model.dart';
import 'package:urolog/features/konsulen/repository/presentation/view/epa_repository_konsulen/epa_assesment_konsulen_repository.dart';
import 'package:urolog/features/konsulen/repository/presentation/view/epa_repository_konsulen/epa_repositori_k.dart';
import 'package:urolog/features/konsulen/repository/presentation/view/repository_konsulen.dart';
import 'package:urolog/features/konsulen/repository/presentation/view/resident/resident_repository.dart';
import 'package:urolog/features/konsulen/repository/presentation/view/resident/resident_screen_detail_konsulen.dart';
import 'package:urolog/features/konsulen/repository/presentation/view/teaching_staff/teaching_staff.dart';
import 'package:urolog/features/konsulen/repository/presentation/view/teaching_staff/teaching_staff_detail.dart';
import 'package:urolog/features/ppds/pending_assesment/presentation/view/epa_pending_assessment.dart';
import 'package:urolog/features/ppds/accept_assesment/presentation/view/accept_assessment.dart';
import 'package:urolog/features/ppds/dashboard_detail_card/presentation/view/dashboard_detail_card.dart';
import 'package:urolog/features/ppds/epa_assessment/presentation/view/epa_assessment_screen.dart';
import 'package:urolog/features/ppds/epa_procedure_log/presentation/view/epa_procedure_log.dart';
import 'package:urolog/features/ppds/reject_assesment/presentation/view/expired_assessment.dart';
import 'package:urolog/features/ppds/reject_assesment/presentation/view/reject_assessment.dart';
import 'package:urolog/features/ppds/mini_cex/presentation/view/mini_cex_screen.dart';
import 'package:urolog/features/ppds/repository/presentation/view/epa_assesment/epa_assesment_repository.dart';
import 'package:urolog/features/ppds/repository/presentation/view/resident/resident_ppds_detail_view.dart';
import 'package:urolog/features/ppds/repository/presentation/view/resident/resident_ppds_view.dart';
import 'package:urolog/features/ppds/repository/presentation/view/teaching_staff/detail_teaching_staff_ppds.dart';
import 'package:urolog/features/ppds/repository/presentation/view/teaching_staff/teaching_staff_ppds.dart';
import 'package:urolog/navigation_screen.dart';

import '../../../features/ppds/repository/presentation/view/repository.dart';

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
        path: '/epa_assesment_repository',
        name: 'epa_assesment_repository', // Added name
        builder: (context, state) {
          return EpaAssesmentPpdsRepository();
        },
      ),

      GoRoute(
        path: '/dashboard_detail_card',
        name: 'dashboard_detail_card',
        builder: (context, state) {
          final setupId = state.extra as int;
          return DashboardDetailCardScreen(setupId: setupId);
        },
      ),
      GoRoute(
        path: '/epa_konsulen',
        name: 'epa_konsulen', // Added name
        builder: (context, state) {
          return EpaProcedureLogKonsulen(); //  return ActiveAssessmentSecreen();
        },
      ),
      GoRoute(
        path: '/repository_konsulen_dashboard',
        name: 'repository_konsulen_dashboard', // Added name
        builder: (context, state) {
          final setupId = state.extra as int;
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
        path: '/pending_assesment',
        name: 'pending_assesment', // Added name
        builder: (context, state) {
          final statusId = state.extra as String;
          return PendingAssesment(statusId: statusId);
        },
      ),

      GoRoute(
        path: '/accept_assesment',
        name: 'accept_assesment', // Added name
        builder: (context, state) {
          final statusId = state.extra as String;
          return AcceptAssesment(statusId: statusId);
        },
      ),

      GoRoute(
        path: '/reject_assesment',
        name: 'reject_assesment', // Added name
        builder: (context, state) {
          final statusId = state.extra as String;
          return RejectAssessment(statusId: statusId);
        },
      ),
      GoRoute(
        path: '/expired_assesment',
        name: 'expired_assesment', // Added name
        builder: (context, state) {
          final statusId = state.extra as String;
          return ExpiredAssessment(statusId: statusId);
        },
      ),

      GoRoute(
        path: '/repository',
        name: 'repository', // Added name
        builder: (context, state) {
          return Repository();
        },
      ),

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
        path: '/teaching_staff_ppds',
        name: 'teaching_staff_ppds', // Added name
        builder: (context, state) {
          return TeachingStaffPpdsScreen();
        },
      ),
      GoRoute(
        path: '/teaching_staff_detail',
        name: 'teaching_staff_detail',
        builder: (context, state) {
          final doctor = state.extra as DataKonsulenResponseTeaching;
          return TeachingStaffDetail(doctor: doctor);
        },
      ),
      GoRoute(
        path: '/teaching_staff_detail_ppds',
        name: 'teaching_staff_detail_ppds', // Added name
        builder: (context, state) {
          final konsulenId = state.extra as int;
          return TeachingStaffDetailScreenPpds(konsulenId: konsulenId);
        },
      ),
      GoRoute(
        path: '/resident_ppds_detail',
        name: 'resident_ppds_detail', // Added name
        builder: (context, state) {
          final studentId = state.extra as int;
          return ResidentDetailScreenPpds(studentId: studentId);
        },
      ),

      GoRoute(
        path: '/resident_detail_konsulen',
        name: 'resident_detail_konsulen', // Added name
        builder: (context, state) {
          final doctor = state.extra as ResidentData;
          return ResidentScreenDetailKonsulen(doctor: doctor);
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
        path: '/resident_ppds_repository',
        name: 'residen_ppds_repository', // Added name
        builder: (context, state) {
          return ResidentRepositoryPpdsScreen();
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
          return DashboardDetailCardScreenKonsulen(setupId: setupId);
        },
      ),
      GoRoute(
        path: '/epa_assesment_konsulen_repository',
        name: 'epa_assesment_konsulen_repository', // Added name
        builder: (context, state) {
          return EpaAssesmentKonsulenRepository();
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
