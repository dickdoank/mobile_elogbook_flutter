import 'package:dio/dio.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';
import '../../../../../database/model/procedure/create_procedure_log_request_model.dart';
import '../../model/create_procedure_log_response_model.dart' hide Response;

final class CreateProcedureLogApi {
  CreateProcedureLogApi._internal();
  static final CreateProcedureLogApi _singleton =
      CreateProcedureLogApi._internal();
  static CreateProcedureLogApi get instance => _singleton;

  Future<CreateProcedureLogResponseModel> call(
    CreateProcedureLogRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.createProcedurelog(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = CreateProcedureLogResponseModel.fromJson(response.data);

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
