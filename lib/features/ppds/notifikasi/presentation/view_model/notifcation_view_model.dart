// lib/features/ppds/notifikasi/presentation/view_model/notification_push_message_view_model.dart
import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

import 'package:urolog/app/constants/app_constants.dart'; // kKeyUserID
import 'package:urolog/utils/di.dart'; // appData
import 'package:urolog/utils/toast.dart';

import '../../data/repositories/notif_push_message_rx.dart';
import '../../model/notification_push_message_response_model.dart';

class NotificationPushMessageViewModel extends ChangeNotifier {
  // ===== State
  bool _isSending = false;
  String? _error;
  NotificationPushMessageResponseModel? _lastResponse;

  bool get isSending => _isSending;
  String? get error => _error;
  NotificationPushMessageResponseModel? get lastResponse => _lastResponse;

  // ===== Rx
  late final NotificationPushMessageRx _rx = NotificationPushMessageRx(
    empty: NotificationPushMessageResponseModel(
      message: '',
      successCount: 0,
      failureCount: 0,
    ),
    dataFetcher: BehaviorSubject<NotificationPushMessageResponseModel>(),
  );

  ValueStream<NotificationPushMessageResponseModel> get stream => _rx.stream;

  // ===== Kirim ke user tertentu (by id)
  Future<NotificationPushMessageResponseModel?> sendToUser({
    required int userId,
    required String title,
    required String body,
  }) async {
    _isSending = true;
    _error = null;
    notifyListeners();

    try {
      final resp = await _rx.call(userId: userId, title: title, body: body);
      _lastResponse = resp;

      // feedback ringan ke UI
      if ((resp.successCount ?? 0) > 0) {
        ToastUtil.showShortToast('Notifikasi terkirim ✔');
      } else {
        ToastUtil.showShortToast('Tidak ada device yang menerima ❗');
      }
      return resp;
    } catch (e) {
      _error = e.toString();
      ToastUtil.showShortToast('Gagal kirim notifikasi ❌');
      return null;
    } finally {
      _isSending = false;
      notifyListeners();
    }
  }

  Future<NotificationPushMessageResponseModel?> sendToLoggedUser({
    required String title,
    required String body,
  }) async {
    final dynamic rawId = appData.read(kKeyUserID);
    final int? userId =
        (rawId is int) ? rawId : int.tryParse(rawId?.toString() ?? '');

    if (userId == null) {
      _error = 'User ID tidak ditemukan di storage';
      ToastUtil.showShortToast('User tidak valid ❌');
      notifyListeners();
      return null;
    }

    return await sendToUser(userId: userId, title: title, body: body);
  }
}
