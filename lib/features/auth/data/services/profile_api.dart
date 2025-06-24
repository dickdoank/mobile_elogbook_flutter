import 'package:dio/dio.dart';
import 'package:urolog/features/auth/model/login_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class ProfileApi {
  ProfileApi._internal();
  static final ProfileApi _singleton = ProfileApi._internal();
  static ProfileApi get instance => _singleton;

  Future<Response> profile({required String role}) async {
    dynamic data;
    try {
      if (role.isEmpty) {
        throw DataSource.DEFAULT.getFailure();
      } else if (role.toLowerCase() == 'ppds') {
        data = {
          "additionalRelations": ["mahasiswa", "mahasiswa.universitas"],
        };
      } else if (role.toLowerCase() == 'konsulen') {
        data = {
          "additionalRelations": ["konsulen", "konsulen.universitas"],
        };
      } else {
        throw DataSource.DEFAULT.getFailure();
      }

      Response response = await postHttp(Endpoints.profile(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        // var data = LoginResponseModel.fromJson(response.data);

        return response;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
