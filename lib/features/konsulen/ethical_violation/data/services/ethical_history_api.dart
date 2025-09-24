import 'package:dio/dio.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_request.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_response.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class EthicalHistoryApi {
  EthicalHistoryApi._internal();
  static final EthicalHistoryApi _singleton = EthicalHistoryApi._internal();
  static EthicalHistoryApi get instance => _singleton;

  Future<EthicalHistoryResponseModel> call(
    EthicalHistoryRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();
      Response response = await postHttp(Endpoints.EthicaHistori(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return EthicalHistoryResponseModel.fromJson(response.data);
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
