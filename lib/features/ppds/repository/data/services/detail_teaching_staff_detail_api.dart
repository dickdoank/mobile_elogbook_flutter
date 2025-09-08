import 'package:dio/dio.dart';
import 'package:urolog/database/model/repository_ppds/teaching_staff_detail_request_model.dart';
import 'package:urolog/features/ppds/repository/model/resident_model_response.dart';
import 'package:urolog/features/ppds/repository/model/teaching_staff_detail_model_response.dart';

import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class TeachingStaffDetailApi {
  TeachingStaffDetailApi._internal();
  static final TeachingStaffDetailApi _singleton =
      TeachingStaffDetailApi._internal();
  static TeachingStaffDetailApi get instance => _singleton;

  Future<TeachingStaffDetailResponseModel> call(
    TeachingStaffDetailRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.teachingStaffDetail(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = TeachingStaffDetailResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
