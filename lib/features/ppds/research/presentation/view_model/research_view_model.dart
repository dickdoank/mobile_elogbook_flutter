// features/ppds/research/presentation/view_model/research_view_model.dart
import 'package:flutter/foundation.dart';
import 'package:urolog/features/ppds/research/data/services/research_list_api.dart';
import 'package:urolog/features/ppds/research/model/research_list_response_model.dart';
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
      // ⬇ Ambil mahasiswaId yang sudah kamu simpan saat login
      final dynamic mhsIdRaw = await appData.read('kKeyMahasiswaID');
      final int? mhsId =
          (mhsIdRaw is int) ? mhsIdRaw : int.tryParse('$mhsIdRaw');

      if (mhsId == null) {
        throw Exception('Mahasiswa ID belum tersimpan.');
      }

      // (opsional) kalau masih butuh auth user id:
      final dynamic authIdRaw = await appData.read(kKeyStudentId);
      final int? authUserId =
          (authIdRaw is int) ? authIdRaw : int.tryParse('$authIdRaw');

      // BE minta pakai filter mahasiswa.id = <id>
      final req = ResearchListRequestModel(
        usePaginator: true,
        getDataLengthPagitor: 10,
        showRelatedData: true,
        filterData: true,

        keyName: "mahasiswa.id",
        keyOperator: "=",
        keyValue: mhsId.toString(), // ⬅ pakai mhsId disini
        keyLogic: "and",
        orderBy: "inisiate_date",
        orderType: "desc",

        excludeColumn: const ["mahasiswa_id", "konsulen_id"],
        excludedRelations: const ["mahasiswa", "konsulen"],
        flattenKeys: const [
          "mahasiswa.nama:agent_of_change_name",
          "konsulen.nama",
        ],
        additionalRelations: const [
          "history.status",
          "history.stateStatus",
          "history",
        ],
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
