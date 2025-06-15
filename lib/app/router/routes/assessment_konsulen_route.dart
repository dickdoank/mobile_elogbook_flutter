import 'package:go_router/go_router.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/approve_assessment_screen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_epa_screen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_approve_assessment_screen.dart';
import 'package:urolog/features/konsulen/research/presentation/view/research_detail_screen_konsulen.dart';
import 'package:urolog/features/konsulen/research/presentation/view/research_screen_konsulen.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_detail_screen.dart';
import 'package:urolog/features/ppds/research/model/research_response_index.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_list.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_screen.dart';

class AssessmentKonsulenRoute {
  static List<GoRoute> get routes {
    return [
      GoRoute(
        path: '/approve_assessment',
        name: 'approve_assessment', // Added name
        builder: (context, state) {
          return ApproveAssessmentScreen();
        },
      ),

      GoRoute(
        path: '/filled_epa_assessment',
        name: 'filled_epa_assessment', // Added name
        builder: (context, state) {
          return FilledEpaScreen();
        },
      ),

      GoRoute(
        path: '/filled_approve_assessment',
        name: 'filled_approve_assessment', // Added name
        builder: (context, state) {
          return FilledApproveAssessmentScreen();
        },
      ),

    ];
  }
}
