import 'package:flutter/foundation.dart';
import 'package:rxdart/subjects.dart';
import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_response_model.dart';

import '../../data/repositories/mini_cex_penilaian_rx.dart';
import '../../model/penilaian_mini_cex_request_modek.dart';
import '../../model/penilaian_minicex_response_model.dart';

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

  bool _isLoading = false;
  String? _errorMessage;
  PenilaianMiniCexResponseModel? _detail;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  PenilaianMiniCexResponseModel? get detail => _detail;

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

  /// Reset state
  void reset() {
    _isLoading = false;
    _errorMessage = null;
    _detail = null;
    notifyListeners();
  }
}
