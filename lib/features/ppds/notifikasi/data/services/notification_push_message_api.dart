import 'package:dio/dio.dart';

import 'package:urolog/features/ppds/notifikasi/model/notification_push_message_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';
import 'package:urolog/shared/networks/exception_handler/data_source.dart';

final class NotificationPushMessageApi {
  NotificationPushMessageApi._internal();
  static final NotificationPushMessageApi _singleton =
      NotificationPushMessageApi._internal();
  static NotificationPushMessageApi get instance => _singleton;

  /// Kirim test push notification ke BE
  Future<NotificationPushMessageResponseModel> call({
    required int userId,
    required String title,
    required String body,
  }) async {
    try {
      final payload = {"user_id": userId, "title": title, "body": body};

      Response response = await postHttp(Endpoints.notifPushMessage(), payload);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return NotificationPushMessageResponseModel.fromJson(response.data);
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      throw ErrorHandler.handle(error).failure;
    }
  }
}
