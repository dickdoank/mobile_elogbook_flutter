import 'package:dio/dio.dart';
import 'package:urolog/database/model/epa_assesment/accept_epa_konsulen_request_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../model/accept_epa_assesment_konsulen_response_model.dart';

final class AcceptEpaAssesmentKonsulenApi {
  AcceptEpaAssesmentKonsulenApi._internal();
  static final AcceptEpaAssesmentKonsulenApi _singleton =
      AcceptEpaAssesmentKonsulenApi._internal();
  static AcceptEpaAssesmentKonsulenApi get instance => _singleton;

  Future<AcceptEpaAssesmentKonsulenResponseModel> call(
    AcceptEpaKonsulenRequestModel requestData,
  ) async {
    try {
      final formData = await requestData.toFormData();

      Response response = await postHttp(
        Endpoints.acceptEpaKonsulen(),
        formData,
        Options(contentType: 'multipart/form-data'),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = AcceptEpaAssesmentKonsulenResponseModel.fromJson(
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
