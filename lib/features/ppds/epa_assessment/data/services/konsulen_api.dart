import 'package:dio/dio.dart';
import 'package:urolog/features/ppds/epa_assessment/model/konsulen_response_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../../../../database/model/konsulen/konsulen_reqyest_model.dart';

final class KonsulenApi {
  KonsulenApi._internal();
  static final KonsulenApi _singleton = KonsulenApi._internal();
  static KonsulenApi get instance => _singleton;

  Future<KonsulenResponseModel> call(KonsulenRequestModel requestData) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.konsulen(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = KonsulenResponseModel.fromJson(response.data);

        return data;
      } else {
        // ignore: only_throw_errors
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // ignore: only_throw_errors
      throw ErrorHandler.handle(error).failure;
    }
  }
}
