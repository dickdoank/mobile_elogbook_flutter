import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/ppds/epa_procedure_log/response/status_log_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../../../../../database/model/epa_assesment/status_log_request_model.dart';
import '../services/status_log_api.dart';

final class StatusLogRx extends RxResponseInt<StatusLogResponseModel> {
  final api = StatusLogApi.instance;

  StatusLogRx({required super.empty, required super.dataFetcher});

  // (opsional) spesifikin tipe genericnya
  ValueStream<StatusLogResponseModel> get getFileData => dataFetcher.stream;

  Future<StatusLogResponseModel> call({
    required StatusLogRequestModel request,
  }) async {
    try {
      final resp = await api.call(request); // API akan kirim FormData
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<StatusLogResponseModel> handleSuccessWithReturn(data) async {
    log('Status Log success');
    final StatusLogResponseModel response = data;
    ToastUtil.showShortToast('Load StatusLog success ✔');
    return response;
  }

  @override
  Future<StatusLogResponseModel> handleErrorWithReturn(error) async {
    // Beri toast/log lalu kembalikan model kosong agar memenuhi return type
    ToastUtil.showShortToast('Load StatusLog failed ❌');

    // Kamu juga bisa menambahkan: dataFetcher.sink.addError(error);
    // lalu pilih rethrow. Tapi karena call() butuh return, kita kembalikan empty.
    return StatusLogResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
