import 'package:dio/dio.dart';

import 'package:urolog/features/ppds/epa_assessment/model/Supervisor_response_model.dart';

import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../../../../database/model/konsulen/supervisor_request_model.dart';

final class SupervisorApi {
  SupervisorApi._internal();
  static final SupervisorApi _singleton = SupervisorApi._internal();
  static SupervisorApi get instance => _singleton;

  Future<SupervisorResponseModel> call(
    SupervisorRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.procedure(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = SupervisorResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
