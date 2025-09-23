import 'package:flutter/foundation.dart';
import 'package:rxdart/subjects.dart';
import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_response_model.dart';

import '../../data/repositories/final_mini_cex_rx.dart';
import '../../data/repositories/mini_cex_penilaian_rx.dart';
import '../../model/penilaian_mini_cex_request_modek.dart';
import '../../model/penilaian_minicex_response_model.dart';

import 'package:urolog/features/konsulen/mini_cex/model/final_score_minicex_request_mode.dart';
import 'package:urolog/features/konsulen/mini_cex/model/final_score_minicex_response_model.dart';

class MiniCexPenilaianViewModel extends ChangeNotifier {
  final MiniCexPenilaianRx _rx = MiniCexPenilaianRx(
    empty: PenilaianMiniCexResponseModel(
      status: 0,
      statusMessage: '',
      dataCount: 0,
      data: [],
    ),
    dataFetcher: BehaviorSubject<PenilaianMiniCexResponseModel>(),
  );

  // ====== Rx untuk Final Score (tambahan)
  final FinalScoreMiniCexRx _finalScoreRx = FinalScoreMiniCexRx(
    empty: FinalScoreMiniCexResponseModel(
      status: 0,
      statusMessage: '',
      dataCount: 0,
      data: [],
    ),
    dataFetcher: BehaviorSubject<FinalScoreMiniCexResponseModel>(),
  );

  bool _isLoading = false;
  String? _errorMessage;
  PenilaianMiniCexResponseModel? _detail;

  // ====== State Final Score (tambahan)
  bool _isLoadingFinal = false;
  String? _finalErrorMessage;
  FinalScoreMiniCexResponseModel? _finalDetail;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  PenilaianMiniCexResponseModel? get detail => _detail;

  // ====== Getters Final Score (tambahan)
  bool get isLoadingFinal => _isLoadingFinal;
  String? get finalErrorMessage => _finalErrorMessage;
  FinalScoreMiniCexResponseModel? get finalDetail => _finalDetail;

  /// Ambil data penilaian MiniCEX konsulen
  Future<void> fetchPenilaian(MiniCexPenilaianRequest request) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _rx.call(request: request);
      _detail = response;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Ambil Final Score MiniCEX (tambahan)
  Future<void> fetchFinalScore(FinalMiniCexRequestModel request) async {
    _isLoadingFinal = true;
    _finalErrorMessage = null;
    notifyListeners();

    try {
      final response = await _finalScoreRx.call(request: request);
      _finalDetail = response;
    } catch (e) {
      _finalErrorMessage = e.toString();
      _finalDetail = FinalScoreMiniCexResponseModel(
        status: 0,
        statusMessage: 'Error',
        dataCount: 0,
        data: [],
      );
    } finally {
      _isLoadingFinal = false;
      notifyListeners();
    }
  }

  /// Reset state
  void reset() {
    _isLoading = false;
    _errorMessage = null;
    _detail = null;

    // reset final score juga (tambahan)
    _isLoadingFinal = false;
    _finalErrorMessage = null;
    _finalDetail = null;

    notifyListeners();
  }
}
