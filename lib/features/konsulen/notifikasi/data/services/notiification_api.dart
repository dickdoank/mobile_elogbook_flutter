import 'package:dio/dio.dart';
import 'package:urolog/database/model/epa_assesment/rating_epa_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/notifikasi/model/notification_response_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/level_of_complexity_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class NotiificationApi {
  NotiificationApi._internal();
  static final NotiificationApi _singleton = NotiificationApi._internal();
  static NotiificationApi get instance => _singleton;

  Future<NotificationResponseModel> call() async {
    try {
      Response response = await postHttp(Endpoints.getNotification());

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = NotificationResponseModel.fromJson(response.data);

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
