import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/konsulen/konsulen_reqyest_model.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/konsulen_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/konsulen_response_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class KonsulenRx extends RxResponseInt<KonsulenResponseModel> {
  final api = KonsulenApi.instance;

  KonsulenRx({required super.empty, required super.dataFetcher});

  // (opsional) spesifikin tipe genericnya
  ValueStream<KonsulenResponseModel> get getFileData => dataFetcher.stream;

  Future<KonsulenResponseModel> call({required String keyValue}) async {
    try {
      final req = KonsulenRequestModel(
        showRelatedData: false,
        filterData: true,
        keyName: "rumahSakits.id",
        keyOperator: "=",
        keyValue: keyValue,
        orderBy: "id",
        orderType: "asc",
      );

      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<KonsulenResponseModel> handleSuccessWithReturn(data) async {
    log('KonsulenRx success');
    final KonsulenResponseModel response = data;
    // ToastUtil.showShortToast('Load konsulen success ✔');
    return response;
  }

  @override
  Future<KonsulenResponseModel> handleErrorWithReturn(error) async {
    // Beri toast/log lalu kembalikan model kosong agar memenuhi return type
    // ToastUtil.showShortToast('Load konsulen failed ❌');

    // Kamu juga bisa menambahkan: dataFetcher.sink.addError(error);
    // lalu pilih rethrow. Tapi karena call() butuh return, kita kembalikan empty.
    return KonsulenResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
