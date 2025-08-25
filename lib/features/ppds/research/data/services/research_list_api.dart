import 'package:dio/dio.dart';
import 'package:urolog/features/ppds/research/model/research_list_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';
import '../../../../../database/model/research/research_reqeust_model.dart';

final class ResearchListApi {
  ResearchListApi._internal();
  static final ResearchListApi _singleton = ResearchListApi._internal();
  static ResearchListApi get instance => _singleton;

  Future<ResearchListResponseModel> call(
    ResearchListRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.researchList(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = ResearchListResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
