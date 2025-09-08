import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:urolog/features/ppds/home/model/dashboard_ppds_response.dart';
import 'package:urolog/features/ppds/home/model/dashboard_chart_ppds_response.dart';

import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class DashboardPpdsApi {
  DashboardPpdsApi._internal();
  static final DashboardPpdsApi _singleton = DashboardPpdsApi._internal();
  static DashboardPpdsApi get instance => _singleton;

  Future<DashboardChartPPPDSResponseModel> getProcedureLogChart({
    required String periodicFilter, // 'week' | 'month' | 'year'
    required String
    showUpChart, // 'procedureLogChart' | 'researchChart' | 'examRequiredChart'
  }) async {
    try {
      final payload = {
        "showUpChart": showUpChart,
        "periodicFilter": periodicFilter,
      };

      log('POST ${Endpoints.ppdsDashboard()}');
      log('payload: $payload');

      final Response response = await postHttp(
        Endpoints.ppdsDashboard(),
        payload,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return DashboardChartPPPDSResponseModel.fromJson(response.data);
      }
      throw DataSource.DEFAULT.getFailure();
    } catch (e) {
      throw Exception('Failed to fetch Procedure Log Chart data');
    }
  }
}
