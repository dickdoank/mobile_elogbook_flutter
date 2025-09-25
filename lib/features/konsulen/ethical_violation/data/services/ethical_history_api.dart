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

  /// Panggil API dengan request yang sudah termasuk page
  Future<EthicalHistoryResponseModel> call(
    EthicalHistoryRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson(); // sudah include page
      Response response = await postHttp(Endpoints.EthicaHistori(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        // pastikan backend mengembalikan dataCount untuk total item
        return EthicalHistoryResponseModel.fromJson(response.data);
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error, stackTrace) {
      // Log error lengkap
      print('EthicalHistoryApi error: $error\n$stackTrace');
      throw ErrorHandler.handle(error).failure;
    }
  }
}
