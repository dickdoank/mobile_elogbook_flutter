import 'package:go_router/go_router.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/approve_assessment_screen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_epa_screen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_approve_assessment_screen.dart';
import 'package:urolog/features/ppds/pending_assesment/presentation/view/detail_precedure_log_assesment.dart';

class AssessmentKonsulenRoute {
  static List<GoRoute> get routes {
    return [
      GoRoute(
        path: '/approve_assessment',
        name: 'approve_assessment', // Added name
        builder: (context, state) {
          final logId = state.extra as int;
          return ApproveAssessmentScreen(logId: logId);
        },
      ),

      GoRoute(
        path: '/filled_epa_assessment',
        name: 'filled_epa_assessment', // Added name
        builder: (context, state) {
          final logId = state.extra as int;
          return FilledEpaScreen(logId: logId);
        },
      ),
      GoRoute(
        path: '/detail_procedure_log_assesment',
        name: 'detail_procedure_log_assesment', // Added name
        builder: (context, state) {
          final logId = state.extra as int;
          return DetailPrecedureLogAssesment(logId: logId);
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
