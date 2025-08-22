import 'package:dio/dio.dart';

import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../model/patient_type_response_model.dart';

final class PatientTypeApi {
  PatientTypeApi._internal();
  static final PatientTypeApi _singleton = PatientTypeApi._internal();
  static PatientTypeApi get instance => _singleton;

  Future<PatientTypeResponseModel> call() async {
    try {
      Response response = await postHttp(Endpoints.patientType());

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = PatientTypeResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
