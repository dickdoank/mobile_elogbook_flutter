import 'package:dio/dio.dart';
import 'package:urolog/database/model/repository_ppds/resident_ppds_detail_request_model.dart';
import 'package:urolog/features/ppds/repository/model/resident_ppds_detail_model_response.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class ResidentPpdsDetailApi {
  ResidentPpdsDetailApi._internal();
  static final ResidentPpdsDetailApi _singleton =
      ResidentPpdsDetailApi._internal();
  static ResidentPpdsDetailApi get instance => _singleton;

  Future<ResidentPpdsDetailResponseModel> call(
    ResidentPpdsDetailRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.residentPpdsDetail(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = ResidentPpdsDetailResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
