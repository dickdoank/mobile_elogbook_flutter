import 'package:go_router/go_router.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/approve_mini_cex_screen.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/filled_approve_mini_cex_screen.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/filled_rejected_mini_cex_screen.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/mini_cex_screen.dart';

class MiniCexKonsulenRoute {
  static List<GoRoute> get routes {
    return [
      GoRoute(
        path: '/mini_cex_list_konsulent',
        name: 'mini_cex_list_konsulent', // Added name
        builder: (context, state) {
          return MiniCexScreen();
        },
      ),
      GoRoute(
        path: '/approve_mini_cex_list_konsulent',
        name: 'approve_mini_cex_list_konsulent', // Added name
        builder: (context, state) {
          final slugId = state.extra as String;
          return ApproveMiniCexScreen(slugID: slugId);
        },
      ),

      GoRoute(
        path: '/filled_mini_cex_list_konsulent',
        name: 'filled_mini_cex_list_konsulent', // Added name
        builder: (context, state) {
          return FilledApproveMiniCexScreen();
        },
      ),
      GoRoute(
        path: '/filled_rejected_mini_cex_list_konsulent',
        name: 'filled_rejected_mini_cex_list_konsulent', // Added name
        builder: (context, state) {
          return FilledRejectedMiniCexScreen();
        },
      ),
    ];
  }
}
