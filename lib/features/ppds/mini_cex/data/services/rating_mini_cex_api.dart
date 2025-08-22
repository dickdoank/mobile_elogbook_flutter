import 'package:dio/dio.dart';
import 'package:urolog/features/ppds/mini_cex/model/rating_mini_cex_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../../../../database/model/mini_cex/division_exam_request_model.dart';
import '../../../../../database/model/mini_cex/rating_mini_cex_request_model.dart';
import '../../model/division_exam_response_model.dart';

final class RatingMiniCexApi {
  RatingMiniCexApi._internal();
  static final RatingMiniCexApi _singleton = RatingMiniCexApi._internal();
  static RatingMiniCexApi get instance => _singleton;

  Future<RatingMiniCexResponseModel> call(
    RatingMiniCexRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.ratingMiniCex(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = RatingMiniCexResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
