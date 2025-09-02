import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/epa_assesment/status_log_request_model_konsulen.dart';
import 'package:urolog/features/konsulen/epa_assessment/data/services/status_log_konsulen_api.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/status_log_request_model_konsulen.dart';
import 'package:urolog/features/ppds/epa_procedure_log/response/status_log_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../../../../../database/model/epa_assesment/status_log_request_model.dart';

final class StatusLogKonsulenRx extends RxResponseInt<StatusLogResponseModelKonsulen> {
  final api = StatusLogKonsulenApi.instance;

  StatusLogKonsulenRx({required super.empty, required super.dataFetcher});

  // (opsional) spesifikin tipe genericnya
  ValueStream<StatusLogResponseModelKonsulen> get getFileData => dataFetcher.stream;

  Future<StatusLogResponseModelKonsulen> call({
    required StatusLogRequestModelKonsulen request,
  }) async {
    try {
      final resp = await api.call(request); // API akan kirim FormData
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<StatusLogResponseModelKonsulen> handleSuccessWithReturn(data) async {
    log('Status Log success');
    final StatusLogResponseModelKonsulen response = data;
    ToastUtil.showShortToast('Load StatusLog success ✔');
    return response;
  }

  @override
  Future<StatusLogResponseModelKonsulen> handleErrorWithReturn(error) async {
    // Beri toast/log lalu kembalikan model kosong agar memenuhi return type
    ToastUtil.showShortToast('Load StatusLog failed ❌');

    // Kamu juga bisa menambahkan: dataFetcher.sink.addError(error);
    // lalu pilih rethrow. Tapi karena call() butuh return, kita kembalikan empty.
    return StatusLogResponseModelKonsulen(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
