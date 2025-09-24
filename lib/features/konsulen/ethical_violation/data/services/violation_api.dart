// lib/features/konsulen/ethical_violation/data/services/violation_api.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../model/violation_request_model.dart';
import '../../model/violation_response_model.dart';

final class ViolationApi {
  ViolationApi._internal();
  static final ViolationApi _singleton = ViolationApi._internal();
  static ViolationApi get instance => _singleton;

  Future<ViolationResponseModel> call(ViolationRequestModel requestData) async {
    try {
      final formData = await requestData.toFormData();

      debugPrint("===== DEBUG REQUEST FORM DATA =====");
      print(formData);

      final Response response = await postHttp(
        Endpoints.ViolationKonsulenPenilaianEtika(),
        formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = ViolationResponseModel.fromJson(response.data);
        print(data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
