import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/konsulen/konsulen_reqyest_model.dart';
import 'package:urolog/database/model/research/research_reqeust_model.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/konsulen_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/konsulen_response_response_model.dart';
import 'package:urolog/features/ppds/research/data/services/research_list_api.dart';
import 'package:urolog/features/ppds/research/model/research_list_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class ResearchListRx extends RxResponseInt<ResearchListResponseModel> {
  final api = ResearchListApi.instance;

  ResearchListRx({required super.empty, required super.dataFetcher});

  // (opsional) spesifikin tipe genericnya
  ValueStream<ResearchListResponseModel> get getFileData => dataFetcher.stream;

  Future<ResearchListResponseModel> call({required String keyValue}) async {
    try {
      final req = ResearchListRequestModel(
        usePaginator: true,
        getDataLengthPagitor: 10,
        showRelatedData: true,
        filterData: true,
        keyName: "mahasiswa.universitas.id",
        keyOperator: "=",
        keyValue: keyValue,
        keyLogic: "and",
        orderBy: "inisiate_date",
        orderType: "desc",
        additionalRelations: const ["history.status", "history.stateStatus"],
      );

      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<ResearchListResponseModel> handleSuccessWithReturn(data) async {
    log('ResearchListRx success');
    final ResearchListResponseModel response = data;
    ToastUtil.showShortToast('Load konsulen success ✔');
    return response;
  }

  @override
  Future<ResearchListResponseModel> handleErrorWithReturn(error) async {
    // Beri toast/log lalu kembalikan model kosong agar memenuhi return type
    ToastUtil.showShortToast('Load konsulen failed ❌');

    // Kamu juga bisa menambahkan: dataFetcher.sink.addError(error);
    // lalu pilih rethrow. Tapi karena call() butuh return, kita kembalikan empty.
    return ResearchListResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
      meta: Meta.empty(),
    );
  }
}
