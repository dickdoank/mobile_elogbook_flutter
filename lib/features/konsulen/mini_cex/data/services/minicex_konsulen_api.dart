import 'package:dio/dio.dart';
import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class MiniCexKonsulenApi {
  MiniCexKonsulenApi._internal();
  static final MiniCexKonsulenApi _singleton = MiniCexKonsulenApi._internal();
  static MiniCexKonsulenApi get instance => _singleton;

  Future<MiniCekKonsulenResponseModel> call(
    MiniCekKonsulenRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(Endpoints.statusMinicex(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = MiniCekKonsulenResponseModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
