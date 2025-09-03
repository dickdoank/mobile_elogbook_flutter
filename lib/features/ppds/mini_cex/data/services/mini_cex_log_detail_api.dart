import 'package:dio/dio.dart';

import 'package:urolog/database/model/mini_cex/mini_cex_log_detail_request_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../model/mini_cex_detail_log_response_model.dart';

final class MiniCexLogDetailApi {
  MiniCexLogDetailApi._internal();
  static final MiniCexLogDetailApi _singleton = MiniCexLogDetailApi._internal();
  static MiniCexLogDetailApi get instance => _singleton;

  Future<MiniCexLogDetailResponseModel> call(
    MiniCexLogDetailRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.minicexLogDetail(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = MiniCexLogDetailResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
