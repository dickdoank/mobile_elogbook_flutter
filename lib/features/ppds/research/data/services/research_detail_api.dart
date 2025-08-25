import 'package:dio/dio.dart';
import 'package:urolog/database/model/research/create_research_request_model.dart';
import 'package:urolog/database/model/research/research_detail_request_model.dart';
import 'package:urolog/features/ppds/research/model/create_research_response_model.dart';
import 'package:urolog/features/ppds/research/model/research_detail_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class ResearchDetailApi {
  ResearchDetailApi._internal();
  static final ResearchDetailApi _singleton = ResearchDetailApi._internal();
  static ResearchDetailApi get instance => _singleton;

  Future<ResearchDetailResponseModel> call(
    ResearchDetailRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.researchDetail(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = ResearchDetailResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
