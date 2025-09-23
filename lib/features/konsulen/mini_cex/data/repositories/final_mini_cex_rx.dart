import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/konsulen/mini_cex/data/services/final_score_api.dart';
import 'package:urolog/features/konsulen/mini_cex/model/final_score_minicex_request_mode.dart';
import 'package:urolog/features/konsulen/mini_cex/model/final_score_minicex_response_model.dart';

import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class FinalScoreMiniCexRx
    extends RxResponseInt<FinalScoreMiniCexResponseModel> {
  final api = FinalScoreMiniCexApi.instance;

  FinalScoreMiniCexRx({required super.empty, required super.dataFetcher});

  ValueStream<FinalScoreMiniCexResponseModel> get getFileData =>
      dataFetcher.stream;

  Future<FinalScoreMiniCexResponseModel> call({
    required FinalMiniCexRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      return handleSuccessWithReturn(resp) as FinalScoreMiniCexResponseModel;
    } catch (error, stackTrace) {
      log(
        'MiniCexPenilaian API call error',
        error: error,
        stackTrace: stackTrace,
      );
      return handleErrorWithReturn(error) as FinalScoreMiniCexResponseModel;
    }
  }

  @override
  dynamic handleSuccessWithReturn(data) {
    final FinalScoreMiniCexResponseModel response = data;
    ToastUtil.showShortToast('Load Penilaian MiniCEX ✔');
    return response;
  }

  @override
  dynamic handleErrorWithReturn(dynamic error) {
    log('MiniCexPenilaian API error', error: error);
    ToastUtil.showShortToast('Load Penilaian MiniCEX ❌');
    return FinalScoreMiniCexResponseModel(
      status: 0,
      statusMessage: 'Error',
      dataCount: 0,
      data: [],
    );
  }
}
