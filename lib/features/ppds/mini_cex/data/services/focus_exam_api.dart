import 'package:dio/dio.dart';

import 'package:urolog/features/ppds/mini_cex/model/focus_exam_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class FocusExamApi {
  FocusExamApi._internal();
  static final FocusExamApi _singleton = FocusExamApi._internal();
  static FocusExamApi get instance => _singleton;

  Future<FocusExamResponseModel> call() async {
    try {
      Response response = await postHttp(Endpoints.focusExam());

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = FocusExamResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
