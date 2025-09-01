// lib/features/ppds/epa_procedure_log/presentation/view_model/status_log_view_model.dart
import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

import '../../data/repositories/status_log_rx.dart';
import '../../response/status_log_response_model.dart';
import '../../../../../database/model/epa_assesment/status_log_request_model.dart';

class StatusLogViewModel extends ChangeNotifier {
  /// Subject untuk menghubungkan Rx ke ViewModel (sesuai pola RxResponseInt)
  final _subject = BehaviorSubject<StatusLogResponseModel>();

  /// State
  bool _loading = false;
  String? _error;
  StatusLogResponseModel _resp = StatusLogResponseModel(
    status: 0,
    statusMessage: 'Empty',
    dataCount: 0,
    data: const [],
  );

  bool get isLoading => _loading;
  String? get error => _error;
  StatusLogResponseModel get response => _resp;

  /// Convenience getter: list data
  List<dynamic> get items => _resp.data ?? const [];

  /// Rx layer
  late final StatusLogRx _rx = StatusLogRx(
    empty: StatusLogResponseModel(
      status: 0,
      statusMessage: 'Empty',
      dataCount: 0,
      data: const [],
    ),
    dataFetcher: _subject,
  );

  StatusLogViewModel() {
    // Sink dari Rx -> ViewModel (auto sync)
    _rx.getFileData.listen(
      (r) {
        _resp = r;
        notifyListeners();
      },
      onError: (e) {
        _error = e.toString();
        notifyListeners();
      },
    );
  }

  /// Fetch utama
  Future<void> fetchStatusLog(StatusLogRequestModel request) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final r = await _rx.call(request: request);
      _resp = r;
    } catch (e) {
      _resp = StatusLogResponseModel(
        status: 0,
        statusMessage: e.toString(),
        dataCount: 0,
        data: const [],
      );
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Optional: refresh dengan request yang sama (kalau kamu simpan lastRequest)
  StatusLogRequestModel? _lastRequest;
  Future<void> fetch(StatusLogRequestModel request) async {
    _lastRequest = request;
    await fetchStatusLog(request);
  }

  Future<void> refresh() async {
    if (_lastRequest != null) {
      await fetchStatusLog(_lastRequest!);
    }
  }

  @override
  void dispose() {
    _subject.close();
    super.dispose();
  }
}
