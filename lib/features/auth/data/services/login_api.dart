// lib/features/auth/data/services/login_api.dart
import 'package:dio/dio.dart';
import 'package:urolog/features/auth/model/login_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class LoginApi {
  LoginApi._internal();
  static final LoginApi _singleton = LoginApi._internal();
  static LoginApi get instance => _singleton;

  Future<LoginResponseModel> login({
    required String studentID,
    required String password,
    String? fcmToken,
  }) async {
    try {
      final Map<String, dynamic> data = {
        "email": studentID,
        "password": password,
        if (fcmToken != null && fcmToken.isNotEmpty) "fcm_token": fcmToken,
      };

      final Response response = await postHttp(Endpoints.login(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LoginResponseModel.fromJson(response.data);
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
