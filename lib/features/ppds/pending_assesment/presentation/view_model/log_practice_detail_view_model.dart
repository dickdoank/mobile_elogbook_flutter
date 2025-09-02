// lib/features/ppds/pending_assesment/presentation/view_model/log_practical_detail_vm.dart
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:rxdart/subjects.dart';

import 'package:urolog/features/ppds/pending_assesment/model/log_practice_detail_response_model.dart';

import '../../data/repositories/log_practical_detail_rx.dart';

class LogPracticalDetailViewModel extends ChangeNotifier {
  bool _loading = false;
  String? _error;
  LogPracticeDetailResponseModel _data = LogPracticeDetailResponseModel.empty();

  bool get isLoading => _loading;
  String? get error => _error;
  LogPracticeDetailResponseModel get data => _data;

  // ----- Rx -----
  late final LogPracticalDetailRx _rx;

  LogPracticalDetailViewModel() {
    _rx = LogPracticalDetailRx(
      empty: LogPracticeDetailResponseModel.empty(),
      dataFetcher: BehaviorSubject<LogPracticeDetailResponseModel>(),
    );
  }

  Future<void> fetchDetail(int idLog) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final resp = await _rx.call(logId: idLog);
      _data = resp;
    } catch (e) {
      _error = e.toString();
      _data = LogPracticeDetailResponseModel.empty(_error);
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> refresh(int idLog) => fetchDetail(idLog);

  @override
  void dispose() {
    try {
      _rx.dataFetcher.close();
    } catch (_) {}
    super.dispose();
  }
}
