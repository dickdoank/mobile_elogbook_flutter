import 'package:go_router/go_router.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/approve_assessment_screen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_epa_screen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_approve_assessment_screen.dart';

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
          final status = state.extra as int;
          return FilledApproveAssessmentScreen(status: status);
        },
      ),
    ];
  }
}
