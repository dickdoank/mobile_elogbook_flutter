import 'package:dio/dio.dart';
import 'package:urolog/features/konsulen/home/model/DashboardCardKonsulenResponse.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';


final class DashboardCardKonsulenApi {
  DashboardCardKonsulenApi._internal();
  static final DashboardCardKonsulenApi _singleton =
      DashboardCardKonsulenApi._internal();
  static DashboardCardKonsulenApi get instance => _singleton;

  Future<DashboardCardKonsulenResponse> call() async {
    try {
      Response response = await postHttp(Endpoints.dashboardCardKonsulen());

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = DashboardCardKonsulenResponse.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
