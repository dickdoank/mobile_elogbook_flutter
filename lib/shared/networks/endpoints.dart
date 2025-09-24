// ignore_for_file: constant_identifier_names

const String url = "https://e-loogbook.devapbatech.com/api/";
const String imageUrl = "";

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

final class Endpoints {
  Endpoints._();
  static String login() => "auth/loginToken";
  static String dashboardPpds() => "dashboard/ppds";
  static String signup() => "signup";
  static String procedure() => "tindakan";
  static String konsulen() => 'konsulen';
  static String practicalActivitiesLog() => 'log-kegiatan-praktik';
  static String researchList() => 'research';
  static String setupIndexResearch() => 'setup/index';
  static String createResearch() => 'research/create';
  static String dashboardCard() => 'ppds-dashboard/card';
  static String researchDetail() => 'research/show';
  static String logPracticeDetail() => 'log-kegiatan-praktik/show';
  static String cardPpdsDetail() => 'ppds-dashboard/card-detail';
  static String researchUpdate() => 'research/history/update';
  static String createMiniCex() => 'ujian/create';
  static String residentPpds() => 'mahasiswa';
  static String teachingStaffDetail() => 'konsulen/show';
  static String residentPpdsDetail() => 'mahasiswa/show';
  static String focusExam() => 'focus-ujian';
  static String location() => 'departement-ujian';
  static String patientType() => 'type-pasien';
  static String divisionExam() => 'divisi-ujian';
  static String ratingMiniCex() => 'rating';
  static String notifPushMessage() => 'test-push-message';
  static String examIndex() => 'ujian';
  static String minicexLogDetail() => 'ujian/show';
  static String statusLog() => 'status';
  static String profileEdit() => 'profile/edit-profile';
  static String createProcedurelog() =>
      'combinated-log-praktik-mahasiswa/create';
  static String getNotification() => 'notifications/refresh';
  static String levelOfComplexity() => '/rating';
  static String procedureGroup() => 'group-tindakan';
  static String notificationsRefresh() => 'notifications/refresh';
  static String profile() => "profile";
  static String ppdsDashboard() => "ppds-dashboard";

  //========================//
  //Konsulen
  //======================//
  static String acceptEpaKonsulen() => 'penilaian-log-kegiatan';
  static String rejectEpaKonsulen() => 'penilaian-log-kegiatan/tolak';
  static String dashboardKonsulen() => "konsulen-dashboard";
  static String dashboardCardKonsulen() => "konsulen-dashboard/card";
  static String cardKonsulenDetail() => 'konsulen-dashboard/card-detail';
  static String detailEpaProcedureLogKonsulen() =>
      'list-mahasiswa-praktik-for-konsulen';
  static String approveMinicex() => 'ujian/tambah-penilaian';

  static String researchKonsulenComplete() => "research/konsulen-complete";
  static String researchKonsulenActive() => "research/konsulen-active";
  static String researchDetailKonsulen() => 'research/show';
  static String researchApproveKonsulen() => 'research/history/update';
  static String teachingStaffkonsulen() => 'konsulen';
  static String residentKonsulen() => 'mahasiswa';
  static String statusMinicex() => 'status';
  static String miniCexKonsulen() => 'mahasiswa';
  static String penilaianMiniCexKonsulen() => 'penilaian';
  static String miniCexKonsulenExpandSatu() => 'ujian/show';
  static String residentKonsulenEthical() => 'mahasiswa';
  static String EthicaHistori() => 'penilaian-etika';
  static String ViolationKonsulenPenilaianEtika() => 'penilaian-etika/create';
}
