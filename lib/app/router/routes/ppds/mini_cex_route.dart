import 'package:go_router/go_router.dart';
import 'package:urolog/features/ppds/active_assessment/presentation/view/approve_epa_assessment_screen.dart';
import 'package:urolog/features/ppds/mini_cex/presentation/view/active_minicex_list.dart';
import 'package:urolog/features/ppds/mini_cex/presentation/view/filled_mini_cex_screen.dart';
import 'package:urolog/features/ppds/mini_cex/presentation/view/mini_cex_list.dart';
import 'package:urolog/features/ppds/notifikasi/presentation/view/notification_screen.dart';

class MiniCexRoute {
  static List<GoRoute> get routes {
    return [
      GoRoute(
        path: '/mini_cex_list',
        name: 'mini_cex_list', // Added name
        builder: (context, state) {
          return MiniCexList();
        },
      ),
      GoRoute(
        path: '/active_mini_cex_list',
        name: 'active_mini_cex_list', // Added name
        builder: (context, state) {
          final status = state.extra as int;
          return ActiveMinicexList(status: status);
        },
      ),

      GoRoute(
        path: '/filled_mini_cex_screen',
        name: 'filled_mini_cex_screen', // Added name
        builder: (context, state) {
          final status = state.extra as int;
          return FilledMiniCexScreen(status: status);
        },
      ),
    ];
  }
}
