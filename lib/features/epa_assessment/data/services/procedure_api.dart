import 'package:dio/dio.dart';
import 'package:urolog/features/epa_assessment/model/procedure_response_model.dart';

import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';


final class ProcedureApi {
  ProcedureApi._internal();
  static final ProcedureApi _singleton = ProcedureApi._internal();
  static ProcedureApi get instance => _singleton;

  Future<ProcedureResponseModel> call() async {
    try {
      Response response = await postHttp(Endpoints.procedure());

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = ProcedureResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
