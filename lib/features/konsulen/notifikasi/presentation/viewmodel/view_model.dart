import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

import 'package:urolog/features/konsulen/notifikasi/model/notification_response_model.dart';
import '../../data/repostiories/notification_rx.dart'; // pakai pathmu sendiri

class NotificationViewModel extends ChangeNotifier {
  late final NotificationRx _rx;

  NotificationResponseModel _data = NotificationResponseModel.empty();
  bool _loading = false;
  String? _error;

  NotificationViewModel({NotificationResponseModel? empty}) {
    if (empty != null) _data = empty;
    _rx = NotificationRx(
      empty: _data,
      dataFetcher: BehaviorSubject<NotificationResponseModel>(),
    );
  }

  // --- getters untuk UI ---
  bool get isLoading => _loading;
  String? get error => _error;
  NotificationResponseModel get data => _data;

  /// ✅ inilah yang dipakai di screen: vm.items
  List<NotificationResponseData> get items => _data.data ?? const [];

  /// (opsional) unread counter buat badge dkk
  int get unreadCount =>
      items
          .where(
            (n) =>
                n.pivot?.status?.name == StatusName.NOT_SEAN ||
                n.pivot?.status?.name == null,
          )
          .length;

  Future<void> load() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _data = await _rx.fetch();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() => load();

  @override
  void dispose() {
    _rx.dataFetcher.close();
    super.dispose();
  }
}
