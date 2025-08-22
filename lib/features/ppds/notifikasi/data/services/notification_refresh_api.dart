import 'package:dio/dio.dart';
import 'package:urolog/features/ppds/epa_assessment/model/konsulen_response_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class NotificationRefreshApi {
  NotificationRefreshApi._internal();
  static final NotificationRefreshApi _singleton =
      NotificationRefreshApi._internal();
  static NotificationRefreshApi get instance => _singleton;

  Future<KonsulenResponseModel> call() async {
    try {
      Response response = await postHttp(Endpoints.notificationsRefresh());

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = KonsulenResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
