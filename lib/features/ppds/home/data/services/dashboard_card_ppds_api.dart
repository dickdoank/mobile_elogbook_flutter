import 'package:dio/dio.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

import '../../model/dashboard_card_ppds_response.dart';

final class DashboardCardPpdsApi {
  DashboardCardPpdsApi._internal();
  static final DashboardCardPpdsApi _singleton =
      DashboardCardPpdsApi._internal();
  static DashboardCardPpdsApi get instance => _singleton;

  Future<DashboardCardPpdsResponse> call() async {
    try {
      Response response = await postHttp(Endpoints.dashboardCard());

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = DashboardCardPpdsResponse.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
