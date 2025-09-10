import 'dart:developer';
import 'package:rxdart/rxdart.dart';

import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import 'package:urolog/database/model/epa_assesment/accept_epa_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/epa_assessment/model/accept_epa_assesment_konsulen_response_model.dart';
import 'package:urolog/features/konsulen/epa_assessment/data/services/accept_epa_assesment_konsulen_api.dart';

final class AcceptEpaAssesmentKonsulenRx
    extends RxResponseInt<AcceptEpaAssesmentKonsulenResponseModel> {
  final api = AcceptEpaAssesmentKonsulenApi.instance;

  AcceptEpaAssesmentKonsulenRx({
    required super.empty,
    required super.dataFetcher,
  });

  ValueStream<AcceptEpaAssesmentKonsulenResponseModel> get stream =>
      dataFetcher.stream;

  Future<AcceptEpaAssesmentKonsulenResponseModel> call({
    required AcceptEpaKonsulenRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<AcceptEpaAssesmentKonsulenResponseModel> handleSuccessWithReturn(
    data,
  ) async {
    log('[AcceptEpaAssesmentKonsulenRx] success');
    ToastUtil.showShortToast('Berhasil memproses ✔');
    return data;
  }

  @override
  Future<AcceptEpaAssesmentKonsulenResponseModel> handleErrorWithReturn(
    error,
  ) async {
    log('[AcceptEpaAssesmentKonsulenRx] failed: $error');
    ToastUtil.showShortToast('Gagal memproses ❌');
    return empty;
  }
}
