import 'package:dio/dio.dart';
import 'package:urolog/database/model/mini_cex/exam_index_request_model.dart';
import 'package:urolog/features/ppds/mini_cex/model/exam_index_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class ExamIndexApi {
  ExamIndexApi._internal();
  static final ExamIndexApi _singleton = ExamIndexApi._internal();
  static ExamIndexApi get instance => _singleton;

  Future<ExamIndexResponseModel> call(ExamIndexRequestModel requestData) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.examIndex(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = ExamIndexResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
