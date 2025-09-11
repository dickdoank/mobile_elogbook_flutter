import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart' show debugPrint;
import 'package:urolog/features/konsulen/repository/model/teaching_staff_request.dart';
import 'package:urolog/features/konsulen/repository/model/teaching_staff_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class TeachingStaffKonsulenApi {
  TeachingStaffKonsulenApi._internal();
  static final TeachingStaffKonsulenApi _singleton =
      TeachingStaffKonsulenApi._internal();
  static TeachingStaffKonsulenApi get instance => _singleton;

  Future<TeachingStaffResponseModel> call(
    TeachingStaffRequest requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(
        Endpoints.teachingStaffkonsulen(),
        data,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = TeachingStaffResponseModel.fromJson(response.data);
        if (kDebugMode) {
          debugPrint(
            "✅ TeachingStaffKonsulenApi success: ${data.dataCount} items",
          );
        }
        return data;
      } else {
        // ignore: only_throw_errors
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // ignore: only_throw_errors
      throw ErrorHandler.handle(error).failure;
    }
  }
}
