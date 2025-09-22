import 'package:dio/dio.dart';
import 'package:urolog/features/konsulen/mini_cex/model/detail_mini_cex/minicex_detail_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/detail_mini_cex/minicex_detail_konsulen_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class MiniCexDetailKonsulenApi {
  MiniCexDetailKonsulenApi._internal();
  static final MiniCexDetailKonsulenApi _singleton =
      MiniCexDetailKonsulenApi._internal();
  static MiniCexDetailKonsulenApi get instance => _singleton;

  Future<MiniCexDetailKonsulenResponseModel> call(
    MiniCexDetailKonsulenRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.minicexLogDetail(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return MiniCexDetailKonsulenResponseModel.fromJson(response.data);
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
