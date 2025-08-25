// features/ppds/research/presentation/view_model/research_view_model.dart
import 'package:flutter/foundation.dart';
import 'package:rxdart/subjects.dart';
import 'package:urolog/features/ppds/research/data/services/research_list_api.dart';
import 'package:urolog/features/ppds/research/model/research_list_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';
import '../../../../../database/model/research/research_reqeust_model.dart';
import '../../../../../app/constants/app_constants.dart';
import '../../../../../utils/di.dart';

class ResearchViewModel extends ChangeNotifier {
  final _api = ResearchListApi.instance;

  bool _loading = false;
  String? _error;
  List<ResearchListData> _items = [];
  Meta _meta = Meta.empty();

  bool get isLoading => _loading;
  String? get error => _error;
  List<ResearchListData> get items => _items;
  Meta get meta => _meta;

  Future<void> loadResearchList() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final dynamic _authId = await appData.read(kKeyUserID); // user.id
      final dynamic _mhsId = await appData.read('kKeyMahasiswaID');
      final int? authUserId =
          (_authId is int) ? _authId : int.tryParse('$_authId');

      final keyName = 'mahasiswa.user.id';
      final keyValueId = authUserId.toString();

      final req = ResearchListRequestModel(
        usePaginator: true,
        getDataLengthPagitor: 10,
        showRelatedData: true,
        filterData: true,

        // ⬇⬇ sesuai request baru
        keyName: "mahasiswa.id",
        keyOperator: "=",
        keyValue: 'keyValueId',
        keyLogic: "and",
        orderBy: "inisiate_date",
        orderType: "desc",

        // sembunyikan kolom
        excludeColumn: const ["mahasiswa_id", "konsulen_id"],

        // sembunyikan relasi (karena nanti di-flatten)
        excludedRelations: const ["mahasiswa", "konsulen"],

        // flatten key relasi → rename jika perlu
        flattenKeys: const [
          "mahasiswa.nama:agent_of_change_name",
          "konsulen.nama",
        ],

        // HARUS ADA untuk ambil latest history; tapi nanti disembunyikan
        additionalRelations: const [
          "history.status",
          "history.stateStatus",
          "history",
        ],

        // BE akan hanya kirim latest history, object history akan di-hide
        showLatestHistoryData: true,
      );

      final resp = await _api.call(req);

      _items = resp.data;
      _meta = resp.meta;
    } catch (e) {
      _error = e.toString();
      ToastUtil.showShortToast('Load research failed ❌');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
