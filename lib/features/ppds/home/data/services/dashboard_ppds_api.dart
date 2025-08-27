import 'package:dio/dio.dart';
import 'package:urolog/features/ppds/home/model/dashboard_ppds_response.dart';
import 'package:urolog/features/ppds/home/model/procedure_log_chart_response_model.dart';

import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class DashboardPpdsApi {
  DashboardPpdsApi._internal();
  static final DashboardPpdsApi _singleton = DashboardPpdsApi._internal();
  static DashboardPpdsApi get instance => _singleton;

  Future<DashboardPpdsResponse> getDashboardData({
    required String procedurePeriodicFilter,
    required String researchPeriodicFilter,
    required String examPeriodicFilter,
    int? tindakan_id,
    required bool showCardCount,
  }) async {
    try {
      // Simulate API call
      dynamic data = {
        "procedurePeriodicFilter": procedurePeriodicFilter,
        "researchPeriodicFilter": researchPeriodicFilter,
        "examPeriodicFilter": examPeriodicFilter,
        "tindakan_id": tindakan_id,
        "showCardCount": showCardCount,
      };
      Response response = await postHttp(Endpoints.dashboardPpds(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = DashboardPpdsResponse.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw Exception('Failed to fetch dashboard data');
    }
  }

  Future<ProcedureLogChartResponseModel> getProcedureLogChart({
    String? periodicFilter,
    String? showUpChart,
  }) async {
    try {
      // Simulate API call
      dynamic data = {
        "showUpChart": showUpChart,
        "periodicFilter": periodicFilter ?? 'week',
      };
      Response response = await postHttp(Endpoints.ppdsDashboard(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = ProcedureLogChartResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw Exception('Failed to fetch Procedure Log Chart data');
    }
  }
}
