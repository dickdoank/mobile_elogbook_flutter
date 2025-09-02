import 'package:go_router/go_router.dart';
import 'package:urolog/features/ppds/pending_assesment/presentation/view/approve_epa_assessment_feedback_screen.dart';
import 'package:urolog/features/ppds/pending_assesment/presentation/view/approve_epa_assessment_screen.dart';

class AssessmentRoute {
  static List<GoRoute> get routes {
    return [
      GoRoute(
        path: '/epa_assessment_active_detail',
        name: 'epa_assessment_active_detail', // Added name
        builder: (context, state) {
          final logId = state.extra as int;
          return ApproveEpaAssessmentScreen(logId: logId);
        },
      ),

      GoRoute(
        path: '/epa_assessment_active_feedback_detail',
        name: 'epa_assessment_active_feedback_detail', // Added name
        builder: (context, state) {
          final status = state.extra as String;
          return ApproveEpaAssessmentFeedbackScreen(status: status);
        },
      ),
    ];
  }
}
