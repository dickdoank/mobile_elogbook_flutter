// lib/features/konsulen/mini_cex/data/services/minicex_approve_api.dart
import 'package:dio/dio.dart';
import 'package:urolog/features/konsulen/mini_cex/model/approve_minicex_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/approve_minicex_response_model.dart'
    hide Response;

import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class MiniCexApproveApi {
  MiniCexApproveApi._internal();
  static final MiniCexApproveApi _singleton = MiniCexApproveApi._internal();
  static MiniCexApproveApi get instance => _singleton;

  Future<ApproveMinicexResponseModel> call(
    ApproveMinicexRequestModel requestData,
  ) async {
    try {
      // Build FormData (support feedback text/file)
      final formData = await requestData.toFormData();

      // Kirim POST ke endpoint approve
      final Response response = await postHttp(
        // GANTI sesuai endpoints kamu
        Endpoints.approveMinicex(),
        formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApproveMinicexResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // konsisten dengan pattern error handling kamu
      throw ErrorHandler.handle(error).failure;
    }
  }
}
