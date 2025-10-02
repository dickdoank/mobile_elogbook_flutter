import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/research/setup_index_request_model.dart';
import 'package:urolog/features/ppds/research/data/services/setup_index_api.dart';
import 'package:urolog/features/ppds/research/model/setup_index_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class SetupIndexRx extends RxResponseInt<SetupIndexResponseModel> {
  final api = SetupIndexApi.instance;

  SetupIndexRx({required super.empty, required super.dataFetcher});

  // (opsional) spesifikin tipe genericnya
  ValueStream<SetupIndexResponseModel> get getFileData => dataFetcher.stream;

  Future<SetupIndexResponseModel> call({
    required SetupIndexRequestModel request,
  }) async {
    try {
      final resp = await api.call(request); // API akan kirim FormData
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<SetupIndexResponseModel> handleSuccessWithReturn(data) async {
    log('SetupIndexRx success');
    final SetupIndexResponseModel response = data;
    // ToastUtil.showShortToast('Load konsulen success ✔');
    return response;
  }

  @override
  Future<SetupIndexResponseModel> handleErrorWithReturn(error) async {
    // Beri toast/log lalu kembalikan model kosong agar memenuhi return type
    // ToastUtil.showShortToast('Load konsulen failed ❌');

    // Kamu juga bisa menambahkan: dataFetcher.sink.addError(error);
    // lalu pilih rethrow. Tapi karena call() butuh return, kita kembalikan empty.
    return SetupIndexResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
