import 'package:go_router/go_router.dart';
import 'package:urolog/features/ppds/pending_assesment/presentation/view/approve_epa_assessment_feedback_screen.dart';
import 'package:urolog/features/ppds/pending_assesment/presentation/view/approve_epa_assessment_screen.dart';
import 'package:urolog/features/ppds/reject_assesment/presentation/view/detail_expired_assesment.dart';
import 'package:urolog/features/ppds/reject_assesment/presentation/view/detail_reject_assesment.dart';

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
        path: '/reject_assesment_detail',
        name: 'reject_assesment_detail', // Added name
        builder: (context, state) {
          final logId = state.extra as int;
          return DetailRejectAssesment(logId: logId);
        },
      ),
      GoRoute(
        path: '/expired_assesment_detail',
        name: 'expired_assesment_detai,', // Added name
        builder: (context, state) {
          final logId = state.extra as int;
          return DetailExpiredAssesment(logId: logId);
        },
      ),

      GoRoute(
        path: '/epa_assessment_active_feedback_detail',
        name: 'epa_assessment_active_feedback_detail', // Added name
        builder: (context, state) {
          final logId = state.extra as int;
          return ApproveEpaAssessmentFeedbackScreen(logId: logId);
        },
      ),
    ];
  }
}
