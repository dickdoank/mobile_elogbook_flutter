import 'package:urolog/app/router/config/navigation_service.dart';
import 'package:urolog/features/konsulen/repository/model/resident/resident_response_model_konsulen.dart';
import 'package:urolog/features/konsulen/repository/model/teaching_staff_response_model.dart';
import 'package:urolog/utils/di.dart';

import '../../../features/ppds/epa_assessment/model/procedure_group_action_response_model.dart';

/// Global instance of NavigationService
final nav = locator<NavigationService>();

extension NavHelpers on NavigationService {
  void toHome() => go('/');
  void toLogin() => go('/login');
  void toForgotPassEmail() => pushNamed('forgotPassEmail');
  void toForgotPassEmailOtp() => pushNamed('forgotPassEmailOtp');
  void toNavigation({int? index}) => gowithExtra('/navigation', extra: index);
  void toCreateNewPass() => pushNamed('createNewPass');

  void toSignup() => pushNamed('signup');
  void toMiniEx() => pushNamed('miniex');
  void toEPA() => pushNamed('epa_assessment');
  void toResearch() => pushNamed('research');
  void toDashboardDetailCard({int? setupId}) =>
      pushNamedWithExtra('dashboard_detail_card', extra: setupId);
  void toEpaKonsulen() => pushNamed('epa_konsulen');
  void toEpaProcedureLog() => pushNamed('epa_procedure_log');
  void toPendingProcedureLog(String? statusId) =>
      pushNamedWithExtra('pending_assesment', extra: statusId);
  void toAcceptProcedurLog(String? statusId) =>
      pushNamedWithExtra('accept_assesment', extra: statusId);
  void toRejectProcedureLog(String? statusId) =>
      pushNamedWithExtra('reject_assesment', extra: statusId);
  void toExpiredProcedurLog(String? statusId) =>
      pushNamedWithExtra('expired_assesment', extra: statusId);
  void toRepository() => pushNamed('repository');
  void toResearchList() => pushNamed('research_list');
  void toResearchDetail(String slug) =>
      pushNamedWithExtra('research-detail', extra: slug);
  void toResearchListKonsulen() => pushNamed('research_list_konsulen');
  void toResearchDetailKonsulen({
    required int status,
    required int researchId,
  }) => pushNamedWithExtra(
    'research_detail_konsulen',
    extra: {'status': status, 'researchId': researchId},
  );
  void toApproveAssessment(int logId) =>
      pushNamedWithExtra('approve_assessment', extra: logId);
  void toFilledEpaAssessment(int logId) =>
      pushNamedWithExtra('filled_epa_assessment', extra: logId);
  void toDetailLogProcedureAssesment(int? logId) =>
      pushNamedWithExtra('detail_procedure_log_assesment', extra: logId);
  void toFilledApproveAssessment(int status) =>
      pushNamedWithExtra('filled_approve_assessment', extra: status);
  void toMiniCexKonsulen() => pushNamed('mini_cex_list_konsulent');
  void toApproveMiniCexKonsulen(String slugID) =>
      pushNamedWithExtra('approve_mini_cex_list_konsulent', extra: slugID);
  void toNotificationKonsulen() => pushNamed('notification_konsulen');
  void toNotification() => pushNamed('notification');
  void toApproveEpaAssessment(int? logId) =>
      pushNamedWithExtra('epa_assessment_active_detail', extra: logId);
  void toRejectAssesmentDetail(int? logId) =>
      pushNamedWithExtra('reject_assesment_detail', extra: logId);
  void toExpiredAssesmentDetail(int? logId) =>
      pushNamedWithExtra('expired_assesment_detail', extra: logId);
  void toApproveEpaAssessmentFeedback(int logId) =>
      pushNamedWithExtra('epa_assessment_active_feedback_detail', extra: logId);
  void toMiniCexList() => pushNamed('mini_cex_list');
  void toCompleteMiniCex(String statusId) =>
      pushNamedWithExtra('complete_mini_cex_list', extra: statusId);
  void toActiveMiniCex(String statusId) =>
      pushNamedWithExtra('active_mini_cex_list', extra: statusId);
  void toRejectMiniCex(String statusId) =>
      pushNamedWithExtra('reject_mini_cex_list', extra: statusId);
  void toFiledMiniCex({String? statusId, required String slug}) {
    pushNamedWithExtra(
      'filled_mini_cex_screen',
      extra: {'statusId': statusId, 'slug': slug},
    );
  }

  void toTeachingStaffpPpdsDetail(int? konsulenId) =>
      pushNamedWithExtra('teaching_staff_detail_ppds', extra: konsulenId);
  void toResidentPpdsDetail(int? studentId) =>
      pushNamedWithExtra('resident_ppds_detail', extra: studentId);

  void toTeachingStaffPpds() => pushNamed('teaching_staff_ppds');

  void toResidentPpdsRepository() =>
      pushNamedWithExtra('residen_ppds_repository');
  void toEpaAssesmentRepository() => pushNamed('epa_assesment_repository');
  void toEpaAssesmentRepositoryDetail(
    int epaAssesmentId,
    DataProcedureGroup group,
  ) => pushNamedWithExtra(
    'epa_assesment_repository_detail',
    extra: {'id': epaAssesmentId, 'group': group},
  );
  //tambahan shidik Teaching Staff
  // void toRepository() => pushNamed('repository_konsulen_dashboard');
  void toRepositoryKonsulen() =>
      pushNamed('repository_konsulen'); //repository_konsulen
  void toTeachingStaff() => pushNamed('teaching_staff');
  void toResident() => pushNamed('research_list');
  void toTeachingStaffDetail({required DataKonsulenResponseTeaching doctor}) {
    pushNamedWithExtra('teaching_staff_detail', extra: doctor);
  }

  void toResidentDetailKonsulen({required ResidentData doctor}) {
    pushNamedWithExtra('resident_detail_konsulen', extra: doctor);
  }

  void toResidentRepositori() => pushNamed('resident_repository');
  void toResearchRejectedKonsulen(int status) =>
      pushNamedWithExtra('research_rejected_konsulen', extra: status);
  void toApproveRejectedAssesmentKonsulen() =>
      pushNamed('approve_rejected_assessment_konsulen');
  void toEpaRepositoriKonsulen() => pushNamed('epa_repository_konsulen');
  void toFilledRejectedMiniCexKonsulen() =>
      pushNamed('filled_rejected_mini_cex_list_konsulent');
  void toFilledApprovedMiniCexKonsulen() =>
      pushNamed('filled_mini_cex_list_konsulent');

  void toDashboardDetailCardKonsulen({int? setupId}) =>
      pushNamedWithExtra('dashboard_detail_card_konsulen', extra: setupId);

  void toEpaAssesmentKonsulenRepository() =>
      pushNamed('epa_assesment_konsulen_repository');

  void goBack() => pop();
}
