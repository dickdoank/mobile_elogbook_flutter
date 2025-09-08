import 'package:dio/dio.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../model/epa_detail_model.dart';

final class EpaDetailApi {
  EpaDetailApi._internal();
  static final EpaDetailApi _singleton = EpaDetailApi._internal();
  static EpaDetailApi get instance => _singleton;

  Future<List<MahasiswaDetail>> call(Map<String, dynamic> requestData) async {
    try {
      Response response = await postHttp(
        Endpoints.detailEpaProcedureLogKonsulen(),
        requestData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final list = response.data['data'] as List<dynamic>? ?? [];
        return list.map((e) => MahasiswaDetail.fromJson(e)).toList();
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
