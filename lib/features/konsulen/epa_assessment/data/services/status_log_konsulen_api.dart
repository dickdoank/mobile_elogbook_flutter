import 'package:dio/dio.dart';
import 'package:urolog/database/model/epa_assesment/status_log_request_model_konsulen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/status_log_request_model_konsulen.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../../../../database/model/epa_assesment/status_log_request_model.dart';

final class StatusLogKonsulenApi {
  StatusLogKonsulenApi._internal();
  static final StatusLogKonsulenApi _singleton = StatusLogKonsulenApi._internal();
  static StatusLogKonsulenApi get instance => _singleton;

  Future<StatusLogResponseModelKonsulen> call(StatusLogRequestModelKonsulen requestData) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.statusLog(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = StatusLogResponseModelKonsulen.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
