import 'package:dio/dio.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../../../../database/model/epa_assesment/status_log_request_model.dart';
import '../../response/status_log_response_model.dart';

final class StatusLogApi {
  StatusLogApi._internal();
  static final StatusLogApi _singleton = StatusLogApi._internal();
  static StatusLogApi get instance => _singleton;

  Future<StatusLogResponseModel> call(StatusLogRequestModel requestData) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.statusLog(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = StatusLogResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
