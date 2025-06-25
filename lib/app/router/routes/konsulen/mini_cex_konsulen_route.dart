import 'package:go_router/go_router.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/approve_assessment_screen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_epa_screen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_approve_assessment_screen.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/approve_mini_cex_screen.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/filled_approve_mini_cex_screen.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/filled_rejected_mini_cex_screen.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/mini_cex_screen.dart';
import 'package:urolog/features/konsulen/research/presentation/view/research_detail_screen_konsulen.dart';
import 'package:urolog/features/konsulen/research/presentation/view/research_screen_konsulen.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_detail_screen.dart';
import 'package:urolog/features/ppds/research/model/research_response_index.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_list.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_screen.dart';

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
          return ApproveMiniCexScreen();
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
