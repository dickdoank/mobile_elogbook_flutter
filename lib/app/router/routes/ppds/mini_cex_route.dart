import 'package:go_router/go_router.dart';
import 'package:urolog/features/ppds/mini_cex/presentation/view/active_minicex_list.dart';
import 'package:urolog/features/ppds/mini_cex/presentation/view/filled_mini_cex_screen.dart';
import 'package:urolog/features/ppds/mini_cex/presentation/view/mini_cex_list.dart';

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
          final statusId = state.extra as String;
          return ActiveMinicexList(statusId: statusId);
        },
      ),

      // GoRoute(
      //   path: '/complete_mini_cex_list',
      //   name: 'complete_mini_cex_list', // Added name
      //   builder: (context, state) {
      //     final status = state.extra as int;
      //     return ActiveMinicexList(status: status);
      //   },
      // ),
      // GoRoute(
      //   path: '/reject_mini_cex_list',
      //   name: 'reject_mini_cex_list', // Added name
      //   builder: (context, state) {
      //     final status = state.extra as int;
      //     return ActiveMinicexList(status: status);
      //   },
      // ),
      GoRoute(
        path: '/filled_mini_cex_screen',
        name: 'filled_mini_cex_screen',
        builder: (context, state) {
          final extra = state.extra;

          if (extra is Map) {
            final slug = (extra['slug'] as String?) ?? '';
            final statusId = (extra['statusId'] as String?) ?? '';
            return FilledMiniCexScreen(slug: slug, statusId: statusId);
          }

          if (extra is String) {
            return FilledMiniCexScreen(slug: extra, statusId: '');
          }

          return const FilledMiniCexScreen(slug: '', statusId: '');
        },
      ),
    ];
  }
}
