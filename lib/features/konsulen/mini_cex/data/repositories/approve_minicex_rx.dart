import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/konsulen/mini_cex/data/services/approve_minicex_api.dart';
import 'package:urolog/features/konsulen/mini_cex/data/services/final_score_api.dart';
import 'package:urolog/features/konsulen/mini_cex/model/approve_minicex_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/approve_minicex_response_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/final_score_minicex_request_mode.dart';
import 'package:urolog/features/konsulen/mini_cex/model/final_score_minicex_response_model.dart';

import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class ApproveMinicexRx
    extends RxResponseInt<ApproveMinicexResponseModel> {
  final api = MiniCexApproveApi.instance;

  ApproveMinicexRx({required super.empty, required super.dataFetcher});

  ValueStream<ApproveMinicexResponseModel> get getFileData =>
      dataFetcher.stream;

  Future<ApproveMinicexResponseModel> call({
    required ApproveMinicexRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      return handleSuccessWithReturn(resp) as ApproveMinicexResponseModel;
    } catch (error, stackTrace) {
      log(
        'MiniCexPenilaian API call error',
        error: error,
        stackTrace: stackTrace,
      );
      return handleErrorWithReturn(error) as ApproveMinicexResponseModel;
    }
  }

  @override
  dynamic handleSuccessWithReturn(data) {
    final ApproveMinicexResponseModel response = data;
    ToastUtil.showShortToast('Approve MiniCEX Succes ✔');
    return response;
  }

  @override
  dynamic handleErrorWithReturn(dynamic error) {
    log('MiniCexPenilaian API error', error: error);
    ToastUtil.showShortToast('Approve MiniCEX Failed ❌');
    return ApproveMinicexResponseModel(status: 0, statusMessage: 'Error');
  }
}
