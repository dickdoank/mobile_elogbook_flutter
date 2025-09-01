import 'package:dio/dio.dart';
import 'package:urolog/database/model/dashboard/dashboard_card_ppds_detail_request_model.dart';
import 'package:urolog/database/model/research/research_detail_request_model.dart';
import 'package:urolog/features/ppds/home/model/dashboard_card_ppds_detail_response.dart';
import 'package:urolog/features/ppds/home/model/dashboard_card_ppds_response.dart';
import 'package:urolog/features/ppds/research/model/research_detail_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class DashboardCardPpdsDetailApi {
  DashboardCardPpdsDetailApi._internal();
  static final DashboardCardPpdsDetailApi _singleton =
      DashboardCardPpdsDetailApi._internal();
  static DashboardCardPpdsDetailApi get instance => _singleton;

  Future<DashboardCardPpdsDetailResponse> call(
    DashboardCardPpdsDetailRequestModel requestData,
  ) async {
    try {
      final data = requestData.toJson();
      print(">>> [REQ BODY] $data");
      Response response = await postHttp(Endpoints.cardPpdsDetail(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = DashboardCardPpdsDetailResponse.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
