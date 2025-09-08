import 'package:dio/dio.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import 'package:urolog/features/konsulen/dashboard_detail_card_konsulen/presentation/detail_view_model/dashboard_card_konsulen_detail_respone.dart';

import '../../../../../database/model/dashboard/dashboard_card_konsulen_detail_request_model.dart';


final class DashboardCardKonsulenDetailApi {
  DashboardCardKonsulenDetailApi._internal();
  static final DashboardCardKonsulenDetailApi _singleton = DashboardCardKonsulenDetailApi._internal();
  static DashboardCardKonsulenDetailApi get instance => _singleton;

  Future<DashboardCardKonsulenDetailResponse> call(
      DashboardCardPpdsDetailRequestModel requestData)
  async {
    try {
      final data = requestData.toJson();
      print(">>> [REQ BODY] $data");
      Response response = await postHttp(Endpoints.cardKonsulenDetail(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = DashboardCardKonsulenDetailResponse.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
