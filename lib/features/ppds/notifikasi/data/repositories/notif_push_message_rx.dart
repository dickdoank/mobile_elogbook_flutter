import 'dart:developer';
import 'package:rxdart/streams.dart';

import 'package:urolog/features/ppds/notifikasi/model/notification_push_message_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../services/notification_push_message_api.dart';

/// Rx wrapper untuk kirim test push message
final class NotificationPushMessageRx
    extends RxResponseInt<NotificationPushMessageResponseModel> {
  final api = NotificationPushMessageApi.instance;

  NotificationPushMessageRx({required super.empty, required super.dataFetcher});

  ValueStream<NotificationPushMessageResponseModel> get stream =>
      dataFetcher.stream;

  Future<NotificationPushMessageResponseModel> call({
    required int userId,
    required String title,
    required String body,
  }) async {
    try {
      final resp = await api.call(userId: userId, title: title, body: body);
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<NotificationPushMessageResponseModel> handleSuccessWithReturn(
    data,
  ) async {
    log('[PushMessage] success');
    final NotificationPushMessageResponseModel resp = data;
    ToastUtil.showShortToast('Push message terkirim ✔');
    return resp;
  }

  @override
  Future<NotificationPushMessageResponseModel> handleErrorWithReturn(
    error,
  ) async {
    ToastUtil.showShortToast('Push message gagal ❌');
    return NotificationPushMessageResponseModel(
      message: error.toString(),
      successCount: 0,
      failureCount: 1,
    );
  }
}
