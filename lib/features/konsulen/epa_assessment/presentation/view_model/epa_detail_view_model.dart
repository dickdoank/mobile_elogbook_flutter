import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

import '../../model/epa_detail_model.dart';
import '../../data/repositories/epa_detail_rx.dart';

class EpaDetailViewModel extends ChangeNotifier {
  final _subject = BehaviorSubject<List<MahasiswaDetail>>();

  bool _loading = false;
  String? _error;
  List<MahasiswaDetail> _resp = [];

  bool get isLoading => _loading;
  String? get error => _error;
  List<MahasiswaDetail> get response => _resp;

  late final EpaDetailRx _rx = EpaDetailRx(empty: [], dataFetcher: _subject);

  EpaDetailViewModel() {
    _rx.stream.listen(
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

  Future<void> fetchDetail(int konsulenId, int statusId) async {
    _loading = true;
    _error = null;
    notifyListeners();

    final request = {
      "usePaginator": true,
      "getDataLengthPagitor": 10,
      "filterData": true,
      "key_name": "praktiks.konsulen.id|praktiks.logKegiatanPraktik.status_id",
      "key_operator": "=|=",
      "key_value": "$konsulenId|$statusId",
      "order_by": "created_at",
      "order_type": "desc",
      "showRelatedData": true,
      "showTimeStamp": false,
      "makeVisibleTimeStamp": "created_at",
      "additionalRelations": ["praktiks.logKegiatanPraktik"],
      "excludedRelations": [
        "status",
        "rumahSakit",
        "mahasiswa",
        "penilaian_etika",
        "konsulen",
        "praktiks.konsulen",
        "praktiks.logKegiatanPraktik.tindakan",
        "pelatihan",
      ],
      "flatten_keys": [
        "rumahSakit.nama",
        "mahasiswa.nama",
        "mahasiswa.universitas.nama",
        "praktiks.logKegiatanPraktik.tindakan.nama:nama_tindakan",
        "praktiks.logKegiatanPraktik.tindakan.deskripsi:desc_tindakan",
      ],
      "excludeColumn": [
        "konsulen_id",
        "mahasiswa_id",
        "pelatihan_id",
        "rumah_sakit_id",
        "tanggal_mulai",
        "tanggal_berakhir",
        "status_applikasi_id",
        "praktiks.mahasiswa_id",
        "praktiks.praktik_id",
        "praktiks.rumah_sakit_id",
        "praktiks.status_applikasi_id",
        "praktiks.pelatihan_mahasiswa_id",
        "praktiks.tanggal_waktu_mulai",
        "praktiks.tanggal_waktu_selesai",
        "praktiks.konsulen_id",
      ],
    };

    try {
      final r = await _rx.call(request: request);
      _resp = r;
    } catch (e) {
      _resp = [];
      _error = e.toString();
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
