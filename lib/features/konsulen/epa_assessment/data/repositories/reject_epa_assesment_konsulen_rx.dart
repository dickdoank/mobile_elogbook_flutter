import 'dart:developer';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/konsulen/epa_assessment/model/reject_epa_assesment_konsulen_respinse_model.dart';

import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';
import '../../../../../database/model/epa_assesment/reject_epa_konsulen_request_model.dart';
import '../services/reject_epa_assesment_konsulen_api.dart';

final class RejectEpaAssesmentKonsulenRx
    extends RxResponseInt<RejectEpaAssesmentKonsulenResponseModel> {
  final api = RejectEpaAssesmentKonsulenApi.instance;

  RejectEpaAssesmentKonsulenRx({
    required super.empty,
    required super.dataFetcher,
  });

  ValueStream<RejectEpaAssesmentKonsulenResponseModel> get stream =>
      dataFetcher.stream;

  Future<RejectEpaAssesmentKonsulenResponseModel> call({
    required RejectEpaKonsulenRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<RejectEpaAssesmentKonsulenResponseModel> handleSuccessWithReturn(
    data,
  ) async {
    log('[RejectEpaAssesmentKonsulenRx] success');
    ToastUtil.showShortToast('Berhasil memproses ✔');
    return data;
  }

  @override
  Future<RejectEpaAssesmentKonsulenResponseModel> handleErrorWithReturn(
    error,
  ) async {
    log('[RejectEpaAssesmentKonsulenRx] failed: $error');
    ToastUtil.showShortToast('Gagal memproses ❌');
    return empty;
  }
}
