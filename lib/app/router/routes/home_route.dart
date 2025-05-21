import 'package:go_router/go_router.dart';
import 'package:urolog/features/dashboard_detail_card/presentation/view/dashboard_detail_card.dart';
import 'package:urolog/features/epa_assessment/presentation/view/epa_assessment_screen.dart';
import 'package:urolog/features/mini_cex/presentation/view/mini_cex_screen.dart';
import 'package:urolog/features/research/presentation/view/research_screen.dart';
import 'package:urolog/navigation_screen.dart';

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
        path: '/research',
        name: 'research', // Added name
        builder: (context, state) {
          return ResearchScreen();
        },
      ),

      GoRoute(
        path: '/dashboard_detail_card',
        name: 'dashboard_detail_card', // Added name
        builder: (context, state) {
          return DashboardDetailCardScreen();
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
