import 'package:dio/dio.dart';
import 'package:urolog/database/model/mini_cex/create_exam_request_model.dart';
import 'package:urolog/database/model/repository_ppds/resident_ppds_request_model.dart';
import 'package:urolog/features/ppds/repository/model/resident_model_response.dart';

import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class ResidentPpdsApi {
  ResidentPpdsApi._internal();
  static final ResidentPpdsApi _singleton = ResidentPpdsApi._internal();
  static ResidentPpdsApi get instance => _singleton;

  Future<ResidentPpdsResponseModel> call(
    ResidentPpdsRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.residentPpds(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = ResidentPpdsResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
