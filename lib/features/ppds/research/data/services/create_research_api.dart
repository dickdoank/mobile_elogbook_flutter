import 'package:dio/dio.dart';
import 'package:urolog/database/model/research/create_research_request_model.dart';
import 'package:urolog/features/ppds/research/model/create_research_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class CreateResearchApi {
  CreateResearchApi._internal();
  static final CreateResearchApi _singleton = CreateResearchApi._internal();
  static CreateResearchApi get instance => _singleton;

  Future<CreateResearchResponseModel> call(
    CreateResearchRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.createResearch(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = CreateResearchResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
