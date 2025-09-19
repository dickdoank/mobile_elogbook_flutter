import 'dart:developer';
import 'package:rxdart/rxdart.dart';

import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/features/konsulen/notifikasi/model/notification_response_model.dart';

import '../services/notiification_api.dart';

/// Rx untuk fetch notifikasi
final class NotificationRx extends RxResponseInt<NotificationResponseModel> {
  final api = NotiificationApi.instance;

  NotificationRx({required super.empty, required super.dataFetcher});

  /// Stream agar bisa di-listen dari UI/VM
  ValueStream<NotificationResponseModel> get stream => dataFetcher.stream;

  /// Panggil API dan kembalikan model (juga publish ke stream internal)
  Future<NotificationResponseModel> fetch() async {
    try {
      final resp = await api.call();
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<NotificationResponseModel> handleSuccessWithReturn(data) async {
    log('✅ Notification fetch success');
    // push ke stream agar subscriber dapat data
    dataFetcher.add(data);
    return data;
  }

  @override
  Future<NotificationResponseModel> handleErrorWithReturn(error) async {
    log('❌ Notification fetch failed: $error');
    // publish empty agar subscriber tetap dapat emisi & UI bisa handle state kosong
    dataFetcher.add(empty);
    return empty;
  }
}
