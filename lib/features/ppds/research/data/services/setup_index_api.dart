import 'package:dio/dio.dart';
import 'package:urolog/database/model/research/setup_index_request_model.dart';
import 'package:urolog/features/ppds/research/model/setup_index_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class SetupIndexApi {
  SetupIndexApi._internal();
  static final SetupIndexApi _singleton = SetupIndexApi._internal();
  static SetupIndexApi get instance => _singleton;

  Future<SetupIndexResponseModel> call(
    SetupIndexRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.setupIndexResearch(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = SetupIndexResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
