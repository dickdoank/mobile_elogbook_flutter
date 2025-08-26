import 'package:dio/dio.dart';
import 'package:urolog/database/model/research/create_research_request_model.dart';
import 'package:urolog/database/model/research/research_update_request_model.dart';
import 'package:urolog/features/ppds/research/model/research_update_response_model.dart'
    hide Response;
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class ResearchUpdateHistoryApi {
  ResearchUpdateHistoryApi._internal();
  static final ResearchUpdateHistoryApi _singleton =
      ResearchUpdateHistoryApi._internal();
  static ResearchUpdateHistoryApi get instance => _singleton;
  Future<ResearchUpdateHistoryResponseModel> call(
    ResearchUpdateHistoryRequestModel requestData,
  ) async {
    try {
      final formData = await requestData.toFormData();

      Response response = await postHttp(
        Endpoints.researchUpdate(),
        formData,
        Options(contentType: 'multipart/form-data'),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ResearchUpdateHistoryResponseModel.fromJson(response.data);
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
