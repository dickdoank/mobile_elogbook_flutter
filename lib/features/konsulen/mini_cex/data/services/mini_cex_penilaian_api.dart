import 'package:dio/dio.dart';
import 'package:urolog/features/konsulen/mini_cex/model/penilaian_mini_cex_request_modek.dart';

import 'package:urolog/features/konsulen/mini_cex/model/penilaian_minicex_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class MiniCexPenilaianKonsulenApi {
  MiniCexPenilaianKonsulenApi._internal();
  static final MiniCexPenilaianKonsulenApi _singleton =
      MiniCexPenilaianKonsulenApi._internal();
  static MiniCexPenilaianKonsulenApi get instance => _singleton;

  Future<PenilaianMiniCexResponseModel> call(
    MiniCexPenilaianRequest requestData,
  ) async {
    try {
      final data = requestData.toJson();

      Response response = await postHttp(
        Endpoints.penilaianMiniCexKonsulen(),
        data,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = PenilaianMiniCexResponseModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
