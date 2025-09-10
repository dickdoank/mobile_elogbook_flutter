import 'package:dio/dio.dart';
import 'package:urolog/database/model/epa_assesment/rating_epa_konsulen_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/level_of_complexity_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class RatingEpaAssesmentKonsulenApi {
  RatingEpaAssesmentKonsulenApi._internal();
  static final RatingEpaAssesmentKonsulenApi _singleton =
      RatingEpaAssesmentKonsulenApi._internal();
  static RatingEpaAssesmentKonsulenApi get instance => _singleton;

  Future<LevelOfComplexityResponse> call(
    RatingEpaKonsulenRequestModel requestData,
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
