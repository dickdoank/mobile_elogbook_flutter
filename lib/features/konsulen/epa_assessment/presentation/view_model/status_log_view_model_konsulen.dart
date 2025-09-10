// lib/features/konsulen/epa_assessment/presentation/view_model/status_log_view_model_konsulen.dart
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

import 'package:urolog/database/model/epa_assesment/status_log_request_model_konsulen.dart';
import 'package:urolog/features/konsulen/epa_assessment/data/repositories/status_log_konsulen_rx.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/status_log_request_model_konsulen.dart';

// === import untuk accept ===
import 'package:urolog/database/model/epa_assesment/accept_epa_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/epa_assessment/data/repositories/accept_epa_assesment_konsulen_rx.dart';
import 'package:urolog/features/konsulen/epa_assessment/model/accept_epa_assesment_konsulen_response_model.dart';

// === import untuk reject ===
import 'package:urolog/database/model/epa_assesment/reject_epa_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/epa_assessment/data/repositories/reject_epa_assesment_konsulen_rx.dart';
import 'package:urolog/features/konsulen/epa_assessment/model/reject_epa_assesment_konsulen_respinse_model.dart';

class StatusLogViewModelKonsulen extends ChangeNotifier {
  final _subject = BehaviorSubject<StatusLogResponseModelKonsulen>();

  bool _loading = false;
  String? _error;
  StatusLogResponseModelKonsulen _resp = StatusLogResponseModelKonsulen(
    status: 0,
    statusMessage: 'Empty',
    dataCount: 0,
    data: const [],
  );

  bool get isLoading => _loading;
  String? get error => _error;
  StatusLogResponseModelKonsulen get response => _resp;

  List<dynamic> get items => _resp.data ?? const [];

  /// Rx status log
  late final StatusLogKonsulenRx _rx = StatusLogKonsulenRx(
    empty: StatusLogResponseModelKonsulen(
      status: 0,
      statusMessage: 'Empty',
      dataCount: 0,
      data: const [],
    ),
    dataFetcher: _subject,
  );

  /// Rx accept
  late final AcceptEpaAssesmentKonsulenRx _acceptRx =
      AcceptEpaAssesmentKonsulenRx(
        empty: AcceptEpaAssesmentKonsulenResponseModel.empty(),
        dataFetcher: BehaviorSubject<AcceptEpaAssesmentKonsulenResponseModel>(),
      );

  /// Rx reject
  late final RejectEpaAssesmentKonsulenRx _rejectRx =
      RejectEpaAssesmentKonsulenRx(
        empty: RejectEpaAssesmentKonsulenResponseModel.empty(),
        dataFetcher: BehaviorSubject<RejectEpaAssesmentKonsulenResponseModel>(),
      );

  StatusLogRequestModelKonsulen? _lastRequest;

  StatusLogViewModelKonsulen() {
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

  // ===== Actions (Status Log) =====
  Future<void> fetchStatusLog(StatusLogRequestModelKonsulen request) async {
    _lastRequest = request;
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final r = await _rx.call(request: request);
      _resp = r;
    } catch (e) {
      _resp = StatusLogResponseModelKonsulen(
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

  Future<void> fetch(StatusLogRequestModelKonsulen request) =>
      fetchStatusLog(request);

  Future<void> refresh() async {
    if (_lastRequest != null) {
      await fetchStatusLog(_lastRequest!);
    }
  }

  // ===== Actions (Accept) =====
  Future<void> acceptEpa({
    required int logPraktikId,
    required List<int> ratingIds,
    // opsional file
    dynamic file,
  }) async {
    _loading = true;
    notifyListeners();

    try {
      final request = AcceptEpaKonsulenRequestModel(
        logPraktikId: logPraktikId,
        ratingIds: ratingIds,
        deskripsiFile: file,
      );

      final resp = await _acceptRx.call(request: request);

      // bisa langsung refresh status log setelah accept
      await refresh();

      debugPrint('Accept success: ${resp.statusMessage}');
    } catch (e) {
      _error = e.toString();
      debugPrint('Accept error: $e');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  // ===== Actions (Reject) =====
  Future<RejectEpaAssesmentKonsulenResponseModel?> rejectEpa({
    required int logPraktikId,
    String? deskripsiText,
    File? deskripsiFile, // opsional (audio/file)
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final req = RejectEpaKonsulenRequestModel(
        logPraktikId: logPraktikId,
        deskripsiText: deskripsiText,
        deskripsiFile: deskripsiFile,
      );

      final resp = await _rejectRx.call(request: req);

      // refresh list setelah reject
      await refresh();

      debugPrint('Reject success: ${resp.statusMessage}');
      return resp;
    } catch (e) {
      _error = e.toString();
      debugPrint('Reject error: $e');
      return null;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _subject.close();
    super.dispose();
  }
}
