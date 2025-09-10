import 'package:dio/dio.dart';
import 'package:urolog/database/model/epa_assesment/reject_epa_konsulen_request_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../model/reject_epa_assesment_konsulen_respinse_model.dart';

final class RejectEpaAssesmentKonsulenApi {
  RejectEpaAssesmentKonsulenApi._internal();
  static final RejectEpaAssesmentKonsulenApi _singleton =
      RejectEpaAssesmentKonsulenApi._internal();
  static RejectEpaAssesmentKonsulenApi get instance => _singleton;

  Future<RejectEpaAssesmentKonsulenResponseModel> call(
    RejectEpaKonsulenRequestModel requestData,
  ) async {
    try {
      final formData = requestData.toFormData();

      Response response = await postHttp(
        Endpoints.rejectEpaKonsulen(),
        formData,
        Options(contentType: 'multipart/form-data'),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = RejectEpaAssesmentKonsulenResponseModel.fromJson(
          response.data,
        );
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
