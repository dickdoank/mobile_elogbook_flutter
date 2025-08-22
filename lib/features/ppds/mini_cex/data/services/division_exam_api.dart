import 'package:dio/dio.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../../../../database/model/mini_cex/division_exam_request_model.dart';
import '../../model/division_exam_response_model.dart';

final class DivisionExamApi {
  DivisionExamApi._internal();
  static final DivisionExamApi _singleton = DivisionExamApi._internal();
  static DivisionExamApi get instance => _singleton;

  Future<DivisionExamResponseModel> call(
    DivisionExamRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.divisionExam(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = DivisionExamResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
