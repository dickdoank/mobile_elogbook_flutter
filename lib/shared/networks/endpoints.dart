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
  static String researchList() => 'research';
  static String createResearch() => 'research/create';
  static String createProcedurelog() =>
      'combinated-log-praktik-mahasiswa/create';
  static String levelOfComplexity() => '/rating';
  static String procedureGroup() => 'group-tindakan';
  static String profile() => "profile";
  static String ppdsDashboard() => "ppds-dashboard";
}
