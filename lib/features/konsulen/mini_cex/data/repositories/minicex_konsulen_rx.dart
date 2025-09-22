import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/konsulen/mini_cex/data/services/minicex_konsulen_api.dart';
import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

/// RX wrapper untuk MiniCex Konsulen
final class MiniCekKonsulenRx
    extends RxResponseInt<MiniCekKonsulenResponseModel> {
  final api = MiniCexKonsulenApi.instance;

  MiniCekKonsulenRx({required super.empty, required super.dataFetcher});

  ValueStream<MiniCekKonsulenResponseModel> get getFileData =>
      dataFetcher.stream;

  Future<MiniCekKonsulenResponseModel> call({
    required MiniCekKonsulenRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      return handleSuccessWithReturn(resp) as MiniCekKonsulenResponseModel;
    } catch (error, stackTrace) {
      log(
        'MiniCekKonsulen API call error',
        error: error,
        stackTrace: stackTrace,
      );
      return handleErrorWithReturn(error) as MiniCekKonsulenResponseModel;
    }
  }

  @override
  dynamic handleSuccessWithReturn(data) {
    final MiniCekKonsulenResponseModel response = data;
    log(
      'MiniCekKonsulen success: status=${response.status}, message=${response.statusMessage}',
    );
    ToastUtil.showShortToast('Load MiniCek Konsulen ✔');
    return response;
  }

  @override
  dynamic handleErrorWithReturn(dynamic error) {
    log('MiniCekKonsulen error', error: error);
    ToastUtil.showShortToast('Load MiniCek Konsulen ❌');

    return MiniCekKonsulenResponseModel(
      status: 0,
      statusMessage: 'Error',
      dataCount: 0,
      data: const [],
    );
  }
}
