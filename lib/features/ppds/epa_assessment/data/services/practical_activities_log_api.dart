import 'package:dio/dio.dart';
import 'package:urolog/database/model/epa_assesment/practical_activities_log_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/practical_activities_log_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class PracticalActivitiesLogApi {
  PracticalActivitiesLogApi._internal();
  static final PracticalActivitiesLogApi _singleton =
      PracticalActivitiesLogApi._internal();
  static PracticalActivitiesLogApi get instance => _singleton;

  Future<PracticalActivitiesLogResponseModel> call(
    PracticalActivitiesLogRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(
        Endpoints.practicalActivitiesLog(),
        data,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = PracticalActivitiesLogResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
