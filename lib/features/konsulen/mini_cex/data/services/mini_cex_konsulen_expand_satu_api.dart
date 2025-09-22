import 'package:dio/dio.dart';
import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';

class MiniCexExpandSatuApi {
  MiniCexExpandSatuApi._internal();
  static final MiniCexExpandSatuApi _singleton =
      MiniCexExpandSatuApi._internal();
  static MiniCexExpandSatuApi get instance => _singleton;

  Future<MiniCexExpandSatuResponseModel> call(
    MiniCexExpandSatuRequestModel request,
  ) async {
    final data = request.toJson();

    // Print / log request body sebelum dikirim
    print("➡️ MiniCexExpandSatuApi API request: ${data.toString()}");
    final response = await postHttp(Endpoints.miniCexKonsulen(), data);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return MiniCexExpandSatuResponseModel.fromJson(response.data);
    } else {
      throw Exception("API error ExpandSatu");
    }
  }
}
