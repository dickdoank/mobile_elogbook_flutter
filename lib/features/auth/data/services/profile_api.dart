import 'package:dio/dio.dart';

import '../../../../shared/networks/dio/dio.dart';
import '../../../../shared/networks/endpoints.dart';
import '../../../../shared/networks/exception_handler/data_source.dart';

final class ProfileApi {
  ProfileApi._internal();
  static final ProfileApi _singleton = ProfileApi._internal();
  static ProfileApi get instance => _singleton;

  Future<Response> profile({required String role}) async {
    try {
      final data = {
        "additionalRelations": [
          "konsulen",
          "mahasiswa",
          "mahasiswa.universitas",
          "konsulen.universitas",
        ],
      };

      final response = await postHttp(Endpoints.profile(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
