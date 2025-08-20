import 'package:dio/dio.dart';
import 'package:urolog/database/model/procedure/level_of_complexity_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/level_of_complexity_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class LevelOfComplexityApi {
  LevelOfComplexityApi._internal();
  static final LevelOfComplexityApi _singleton =
      LevelOfComplexityApi._internal();
  static LevelOfComplexityApi get instance => _singleton;

  Future<LevelOfComplexityResponse> call(
    LevelOfComplexityRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.levelOfComplexity(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = LevelOfComplexityResponse.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
