// lib/features/konsulen/mini_cex/presentation/view_model/minicex_detail_konsulen_view_model.dart
import 'package:flutter/foundation.dart';

// ===== Detail MiniCEX (by slug)
import 'package:urolog/features/konsulen/mini_cex/data/services/mini_cex_detail_konsulen_api.dart';
import 'package:urolog/features/konsulen/mini_cex/model/detail_mini_cex/minicex_detail_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/detail_mini_cex/minicex_detail_konsulen_response_model.dart';

// ===== Rating MiniCEX (reuse dari PPDS)
import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/ppds/mini_cex/data/repositories/rating_mini_cex_rx.dart';
import 'package:urolog/features/ppds/mini_cex/model/rating_mini_cex_response_model.dart';
import 'package:urolog/database/model/mini_cex/rating_mini_cex_request_model.dart';

/// ViewModel untuk halaman Approve/Detail MiniCEX (Konsulen)
/// - fetchDetail(slugID): ambil detail ujian
/// - loadRating(...): ambil master rating (mis. Satisfaction / Final Evaluation)
class ApproveMiniCexViewModel extends ChangeNotifier {
  // =========================
  // Detail MiniCEX state
  // =========================
  MiniCexDetailData? detail;
  bool isLoading = false;
  String? errorMessage;

  // =========================
  // Rating state
  // =========================
  final RatingMiniCexRx _ratingRx = RatingMiniCexRx(
    empty: RatingMiniCexResponseModel(
      status: 0,
      statusMessage: '',
      dataCount: 0,
      data: const [],
    ),
    dataFetcher: BehaviorSubject<RatingMiniCexResponseModel>(),
  );

  RatingMiniCexResponseModel? _rating;
  bool _loadingRating = false;
  String? _ratingError;

  RatingMiniCexResponseModel? get rating => _rating;
  bool get loadingRating => _loadingRating;
  String? get ratingError => _ratingError;

  // =========================
  // DETAIL
  // =========================
  Future<void> fetchDetail(String slugID) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final request = MiniCexDetailKonsulenRequestModel(
        slug: slugID,
        additionalRelations: const [
          "levelOfComplexity.rate",
          "satisfying.rate",
          "pasien.type",
          "penilaian.nilai",
          "penilaian.itemPenilaian",
          "mahasiswa.universitas",
          "focus",
          "divisi",
        ],
        excludedRelations: const [
          "mahasiswa",
          "level_of_complexity",
          "satisfying",
          "focus",
          "divisi",
          "pasien",
        ],
        flattenKeys: const [
          "mahasiswa.nama:nama_mahasiswa",
          "mahasiswa.universitas.nama:mahasiswa_univ",
          "divisi.name:nama_divisi",
          "focus.name:nama_focus",
        ],
      );

      final resp = await MiniCexDetailKonsulenApi.instance.call(request);
      detail = resp.data;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // =========================
  // RATING
  // =========================
  /// Ambil master **Rating MiniCEX**.
  ///
  /// Jika kamu ingin lebih spesifik (mis. hanya "Satisfaction" atau group tertentu),
  /// isi [request] dengan filter dari BE. Kalau tidak diisi, akan pakai call default.
  ///
  /// Contoh request untuk ambil "Satisfaction":
  /// ```dart
  /// await vm.loadRating(
  ///   request: RatingMiniCexRequestModel(
  ///     filterData: true,
  ///     keyName: "type",
  ///     keyOperator: "=",
  ///     keyValue: "satisfaction",
  ///     orderBy: "order",
  ///     orderType: "asc",
  ///   ),
  /// );
  /// ```
  Future<void> loadRating({RatingMiniCexRequestModel? request}) async {
    try {
      _loadingRating = true;
      _ratingError = null;
      notifyListeners();

      // Catatan:
      // RatingMiniCexRx di project-mu saat ini tidak expose method yang menerima request custom.
      // Kalau kamu sudah menambahkan overload .call(request), ganti bagian ini jadi:
      //
      // final resp = await _ratingRx.callWithRequest(request);
      //
      // Untuk saat ini pakai default:
      final resp = await _ratingRx.call();
      _rating = resp;
    } catch (e) {
      _ratingError = e.toString();
      _rating = RatingMiniCexResponseModel(
        status: 0,
        statusMessage: _ratingError ?? '',
        dataCount: 0,
        data: const [],
      );
    } finally {
      _loadingRating = false;
      notifyListeners();
    }
  }

  // Utility: ambil detail + rating sekaligus (opsional dipakai di init widget)
  Future<void> fetchDetailAndRatings(
    String slugID, {
    RatingMiniCexRequestModel? ratingRequest,
  }) async {
    await Future.wait([
      fetchDetail(slugID),
      loadRating(request: ratingRequest),
    ]);
  }

  // Reset (kalau perlu)
  void reset() {
    detail = null;
    isLoading = false;
    errorMessage = null;

    _rating = null;
    _loadingRating = false;
    _ratingError = null;

    notifyListeners();
  }
}
