import 'package:dio/dio.dart';
import 'package:urolog/database/model/epa_assesment/log_practice_detail_request_model.dart';
import 'package:urolog/features/ppds/pending_assesment/model/log_practice_detail_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class LogPracticalDetailApi {
  LogPracticalDetailApi._internal();
  static final LogPracticalDetailApi _singleton =
      LogPracticalDetailApi._internal();
  static LogPracticalDetailApi get instance => _singleton;

  Future<LogPracticeDetailResponseModel> call(
    PracticalActivitiesDetailRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.logPracticeDetail(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = LogPracticeDetailResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
