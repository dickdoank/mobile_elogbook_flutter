import 'package:dio/dio.dart';
import 'package:urolog/features/konsulen/home/model/dasboard_grafik_konsulen_response.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class DashboardKonsulenApi {
  DashboardKonsulenApi._internal();
  static final DashboardKonsulenApi _singleton =
      DashboardKonsulenApi._internal();
  static DashboardKonsulenApi get instance => _singleton;

  Future<DasboardGrafikKonsulenResponse> getProcedureLogChartKonsulen({
    String? periodicFilter,
  }) async {
    try {
      // Simulate API call
      dynamic data = {
        "showUpChart": "procedureLogChart",
        "periodicFilter": periodicFilter ?? 'week',
      };
      Response response = await postHttp(Endpoints.ppdsDashboard(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = DasboardGrafikKonsulenResponse.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw Exception('Failed to fetch Procedure Log Chart data');
    }
  }
}
