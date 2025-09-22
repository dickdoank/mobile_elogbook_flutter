import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/konsulen/mini_cex/data/services/mini_cex_konsulen_expand_satu_api.dart';
import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class MiniCexExpandSatuRx
    extends RxResponseInt<MiniCexExpandSatuResponseModel> {
  final api = MiniCexExpandSatuApi.instance;

  MiniCexExpandSatuRx({required super.empty, required super.dataFetcher});

  ValueStream<MiniCexExpandSatuResponseModel> get getFileData =>
      dataFetcher.stream;

  Future<MiniCexExpandSatuResponseModel> call({
    required MiniCexExpandSatuRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      return handleSuccessWithReturn(resp) as MiniCexExpandSatuResponseModel;
    } catch (error, stackTrace) {
      log('ExpandSatu API call error', error: error, stackTrace: stackTrace);
      return handleErrorWithReturn(error) as MiniCexExpandSatuResponseModel;
    }
  }

  @override
  dynamic handleSuccessWithReturn(data) {
    final MiniCexExpandSatuResponseModel response = data;
    ToastUtil.showShortToast('Load Expand 1 ✔');
    return response;
  }

  @override
  dynamic handleErrorWithReturn(dynamic error) {
    log('ExpandSatu API error', error: error);
    ToastUtil.showShortToast('Load Expand 1 ❌');
    return MiniCexExpandSatuResponseModel(
      status: 0,
      statusMessage: 'Error',
      dataCount: 0,
      data: [],
    );
  }
}
