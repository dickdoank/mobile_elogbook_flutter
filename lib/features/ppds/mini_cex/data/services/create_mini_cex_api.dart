import 'package:dio/dio.dart';
import 'package:urolog/database/model/mini_cex/create_exam_request_model.dart';
import 'package:urolog/features/ppds/mini_cex/model/create_mini_cex_response_model.dart'
    hide Response;
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class CreateMiniCexApi {
  CreateMiniCexApi._internal();
  static final CreateMiniCexApi _singleton = CreateMiniCexApi._internal();
  static CreateMiniCexApi get instance => _singleton;

  Future<CreateMiniCexResponseModel> call(
    CreateExamRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.createMiniCex(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = CreateMiniCexResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
