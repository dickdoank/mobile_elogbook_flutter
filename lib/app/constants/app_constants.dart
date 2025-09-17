import 'dart:ui';

final class AppRegExpText {
  AppRegExpText._();
  // Regular Expression
  static String kRegExpEmail =
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
  static String kRegExpPhone =
      // ignore: prefer_adjacent_string_concatenation
      "(\\+[0-9]+[\\- \\.]*)?(\\([0-9]+\\)[\\- \\.]*)?" +
      "([0-9][0-9\\- \\.]+[0-9])";

  static String patternMail =
      r"^(([^<>()[\]\\.,;:\s@\']+(\.[^<>()[\]\\.,;:\s@\']+)*)|(\'.+\'))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$";
}

class OrderStatusNo {
  static const String kPENDING = '0'; //order just placed
  static const String kACCEPTED = '10'; //after accepted by shop owner
  static const String kFOODPROCESSING = '20';
  static const String kFOODREADY = '21';
  static const String kFOODPICKED = '30';
  static const String kFOODDELIVERED = '40';
  static const String kCANCELLED = '80';
  static const String kREJECTEDBYSHOP = '90';
  static const String kFAILED = '100';
  static const String kALL = 'all';
}

class DeliveryStatusNo {
  static const String kPENDIG = '0';
  static const String kDELIVERYMANCONFIRMED = '10';
  static const String kDELIVERYSTARTED = '11';
  static const String kARRIVEDATSHOP = '20';
  static const String kONTRANSIT = '30';
  static const String kDELIVERED = '40';
}

class OrderStatusColor {
  //Order Status Color Code
  static const Color kPENDING = Color(0xFF6c757d);
  static const Color kACCEPTED = Color(0xFF0b79fa);
  static const Color kFOODPROCESSING = Color(0xFF31a2b8);
  static const Color kFOODREADY = Color(0xFFffc234);
  static const Color kFOODPICKED = Color(0xFF6658dd);
  static const Color kFOODDELIVERED = Color(0xFF4fa744);
  static const Color kCANCELLED = Color(0xFFdd4246);
  static const Color kREJECTEDBYSHOP = Color(0xFFdd4246);
  static const Color kFAILED = Color(0xFFdd4246);
}

class DeliveryStatusColor {
  //Delivery Status Color Code
  static const Color kPENDING = Color(0xFF6c757d);
  static const Color kDELIVERYMANCONFIRMED = Color(0xFF0b79fa);
  static const Color kDELIVERYSTARTED = Color(0xFF6658dd);
  static const Color kARRIVEDATSHOP = Color(0xFFffc234);
  static const Color kONTRANSIT = Color(0xFFa5d23c);
  static const Color kDELIVERED = Color(0xFF4fa744);
}

const String kImageUrl = 'imageUrl';
// Keys
const String kKeyStatus = 'status';
const String kKeyAvatar = 'avatar';
const String kKeyJsonObject = 'json_object';
const String kKeyJsonArray = 'json_array';
const String kKeyStringData = 'string_data';
const String kKeyMessage = 'message';
const String kKeyData = 'data';
const String kKeyCode = 'code';
const String kKeyIsLoggedIn = 'is_logged_in';
const String kKeyAccessToken = 'access_token';
const String kPhone = 'phone_number';
const String kKeySelectedLocation = 'selected_location';
const String kKeySelectedLat = 'selected_lot';
const String kKeySelectedLng = 'selected_lng';
const String kKeyAddress = 'address';
const String kKeyCurrency = 'currency';
const String kKeyLanguage = 'language';
const String kKeyLanguageCode = 'language_code';
const String kKeyCountryCode = 'language_code';
const String kKeyName = 'name';
const String kKeyToken = 'token';
const String kKeyTokenType = 'token_type';
const String kKeyDeviceToken = 'device_token';
const String kKeyUser = 'user';
const String kKeyEmailVerifiedAt = 'email_verified_at';
const String kKeyPhoneVerifiedAt = 'phone_verified_at';
const String kKeyFaqText = 'faq_text';
const String kKeyTermsAndConditionsText = 'toc_text';
const String kKeyAverageRating = 'average_rating';
const String kKeyViews = 'views';
const String kKeyProvider = 'provider';
const String kFacebook = 'facebook';
const String kApple = 'apple';
const String kGoogle = 'google';
const String kKeyEnglish = 'en';
const String kKeyBahasa = 'id';
const String kKeyFirstName = 'first_name';
const String kKeyStudentId = 'mahasiswa_id';
const String kKeyLastName = 'lst_name';
const String kKeyMahasiswaName = 'kKeyMahasiswaName';
const String kKeyRumahSakitID = 'rumah_sakit_id';
const String kKeyDeviceID = 'device_id';
const String kKeyUserID = 'user_id';
const String kKeyUniversityID = 'universitas_id';
const String kKeyLoginitems = 'login_items';
const String kKeyIsExploring = 'exploring';
const String kKeyRoleName = 'role_name';
const String kKeyUniversityName = 'university_name';
const String kKeySemesterName = 'semester_name';
const String kKeyMajorName = 'major_name';
const String kKeyHospitalName = 'hospital_name';
const String kKeyProfileImage = 'profile_image';
const String kKeyProfileImageUrl = 'profile_image_url';
const String kKeyProfileImagePath = 'profile_image_path';
const String kKeyGender = 'gender';
const String kKeyKonsulenId = 'konsulen_id';
const String kKeyKonsulenRsId = 'konsulen_rs_id';
const String kKeyUrlProfile = 'url_profile_konsulen';

//order statuses

const List<String> kLanguagesKey = [kKeyEnglish, kKeyBahasa];
const Map appLanguages = <String, String>{
  kKeyEnglish: "English",
  kKeyBahasa: 'Bahasa',
};
const Map countriesCode = <String, String>{kKeyEnglish: "US", kKeyBahasa: "ID"};

class DefaultValue {
  static const bool kDefaultBoolean = false;
  static const int kDefaultInt = 0;
  static const double kDefaultDouble = 0.0;
  static const String kDefaultString = '';
}
