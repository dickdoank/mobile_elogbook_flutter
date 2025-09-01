// dashboard_detail_view_model_konsulen.dart
import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

import '../../../home/data/repositories/dashboard_card_ppds_detail_rx.dart';
import '../../../home/model/dashboard_card_ppds_detail_response.dart';

class DashboardDetailCardViewModel extends ChangeNotifier {
  // stream controller untuk dataFetcher Rx
  final _detailSubject = BehaviorSubject<DashboardCardPpdsDetailResponse>();

  bool _loading = false;
  String? _error;
  DashboardCardPpdsDetailResponse? _resp;

  bool get isLoading => _loading;
  String? get error => _error;

  /// Getter utama
  DashboardCardPpdsDetailResponse? get resp => _resp;

  /// Alias agar UI yang memanggil `vm.detail` tetap jalan
  DashboardCardPpdsDetailResponse? get detail => _resp;

  late final DashboardCardPpdsDetailRx _rx = DashboardCardPpdsDetailRx(
    empty: DashboardCardPpdsDetailResponse.empty(),
    dataFetcher: _detailSubject, // inilah dataFetcher-nya
  );

  DashboardDetailCardViewModel() {
    // optional: sync otomatis dari stream
    _rx.getDetailStream.listen((r) {
      _resp = r;
      notifyListeners();
    });
  }

  Future<void> fetchDashboardCardDetail(
    int setupId, {
    bool showHistory = false,
    int historySize = 10,
    int? filterHistoryId,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final r = await _rx.call(
        setupId: setupId,
        showHistory: showHistory,
        historySize: historySize,
        filterHistoryId: filterHistoryId,
      );
      _resp = r;
    } catch (e) {
      _resp = DashboardCardPpdsDetailResponse.empty();
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Mapper: ubah response -> rows untuk Chart
  /// NOTE: sesuai model baru:
  /// - labels ada di `resp.data.labels`
  /// - nilai seri ada di `dataset.yAxis`
  List<Map<String, dynamic>> get chartRows {
    final labels = resp?.data?.labels ?? const <String>[];
    final sets = resp?.data?.datasets ?? const <Dataset>[];
    if (labels.isEmpty || sets.isEmpty) return const [];

    final rows = <Map<String, dynamic>>[];
    for (final ds in sets) {
      final name = (ds.label ?? '-').trim().isEmpty ? '-' : (ds.label ?? '-');
      final vals = ds.yAxis ?? const <int>[];
      final n = vals.length < labels.length ? vals.length : labels.length;
      for (var i = 0; i < n; i++) {
        rows.add({
          'group': name, // nama dataset
          'procedure': labels[i], // sumbu X
          'totalPoints': vals[i], // sumbu Y
        });
      }
    }
    return rows;
  }

  /// True jika ada isi labels & datasets
  bool get hasData =>
      (resp?.data?.labels?.isNotEmpty ?? false) &&
      (resp?.data?.datasets?.isNotEmpty ?? false);

  @override
  void dispose() {
    _detailSubject.close(); // penting: tutup stream
    super.dispose();
  }
}
