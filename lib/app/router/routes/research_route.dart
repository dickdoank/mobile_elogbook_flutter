import 'package:go_router/go_router.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_rejected_assessment_screen.dart';
import 'package:urolog/features/konsulen/research/presentation/view/research_detail_screen_konsulen.dart';
import 'package:urolog/features/konsulen/research/presentation/view/research_screen_konsulen.dart';
import 'package:urolog/features/ppds/active_assessment/presentation/view/approve_epa_rejected_assessment_feedback_screen.dart';
import 'package:urolog/features/ppds/research/model/research_list_response_model.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_detail_screen.dart';
import 'package:urolog/features/ppds/research/model/research_response_index.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_list.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_screen.dart';

class ResearchRoute {
  static List<GoRoute> get routes {
    return [
      GoRoute(
        path: '/research',
        name: 'research', // Added name
        builder: (context, state) {
          return ResearchScreen();
        },
      ),
      GoRoute(
        path: '/research_list',
        name: 'research_list', // Added name
        builder: (context, state) {
          return ResearchList();
        },
      ),

      GoRoute(
        path: '/research-detail',
        name: 'research-detail',
        builder: (context, state) {
          final slug = state.extra as String;
          return ResearchDetailScreen(slug: slug);
        },
      ),

      GoRoute(
        path: '/research_list_konsulen',
        name: 'research_list_konsulen',
        builder: (context, state) {
          return ResearchScreenKonsulen();
        },
      ),

      GoRoute(
        path: '/research_detail_konsulen',
        name: 'research_detail_konsulen',
        builder: (context, state) {
          final status = state.extra as int;
          return ResearchDetailScreenKonsulen(status: status);
        },
      ),
      GoRoute(
        path: '/research_rejected_konsulen',
        name: 'research_rejected_konsulen',
        builder: (context, state) {
          final status = state.extra as int;
          return FilledRejectedAssessmentScreen(status: status);
        },
      ),
      GoRoute(
        path: '/approve_rejected_assessment_konsulen',
        name: 'approve_rejected_assessment_konsulen',
        builder: (context, state) {
          return ApproveEpaRejectedAssessmentFeedbackScreen();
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
