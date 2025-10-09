import 'package:go_router/go_router.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_rejected_assessment_screen.dart';
import 'package:urolog/features/konsulen/research/presentation/view/research_detail_screen_konsulen.dart';
import 'package:urolog/features/konsulen/research/presentation/view/research_screen_konsulen.dart';

import 'package:urolog/features/ppds/research/presentation/view/research_detail_screen.dart';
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
          final extra = state.extra as Map<String, dynamic>;
          return ResearchDetailScreenKonsulen(
            status: extra['status'] as int,
            researchId: extra['researchId'] as int,
          );
        },
      ),
    ];
  }
}
