import 'dart:developer';
import 'package:rxdart/streams.dart';

import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../../model/penilaian_mini_cex_request_modek.dart';
import '../../model/penilaian_minicex_response_model.dart';
import '../services/mini_cex_penilaian_api.dart';

final class MiniCexPenilaianRx
    extends RxResponseInt<PenilaianMiniCexResponseModel> {
  final api = MiniCexPenilaianKonsulenApi.instance;

  MiniCexPenilaianRx({required super.empty, required super.dataFetcher});

  ValueStream<PenilaianMiniCexResponseModel> get getFileData =>
      dataFetcher.stream;

  Future<PenilaianMiniCexResponseModel> call({
    required MiniCexPenilaianRequest request,
  }) async {
    try {
      final resp = await api.call(request);
      return handleSuccessWithReturn(resp) as PenilaianMiniCexResponseModel;
    } catch (error, stackTrace) {
      log(
        'MiniCexPenilaian API call error',
        error: error,
        stackTrace: stackTrace,
      );
      return handleErrorWithReturn(error) as PenilaianMiniCexResponseModel;
    }
  }

  @override
  dynamic handleSuccessWithReturn(data) {
    final PenilaianMiniCexResponseModel response = data;
    ToastUtil.showShortToast('Load Penilaian MiniCEX ✔');
    return response;
  }

  @override
  dynamic handleErrorWithReturn(dynamic error) {
    log('MiniCexPenilaian API error', error: error);
    ToastUtil.showShortToast('Load Penilaian MiniCEX ❌');
    return PenilaianMiniCexResponseModel(
      status: 0,
      statusMessage: 'Error',
      dataCount: 0,
      data: [],
    );
  }
}
