import 'package:dio/dio.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_request.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_response.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class EthicalViolationApi {
  EthicalViolationApi._internal();
  static final EthicalViolationApi _singleton = EthicalViolationApi._internal();
  static EthicalViolationApi get instance => _singleton;

  Future<EthicalViolationResponseModel> call(
    EthicalViolationRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();
      Response response = await postHttp(
        Endpoints.residentKonsulenEthical(),
        data,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return EthicalViolationResponseModel.fromJson(response.data);
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
