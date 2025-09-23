import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/konsulen/ethical_violation/data/services/ethical_violation_api.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_request.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_response.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class EthicalViolationRx
    extends RxResponseInt<EthicalViolationResponseModel> {
  final EthicalViolationApi api = EthicalViolationApi.instance;

  EthicalViolationRx({required super.empty, required super.dataFetcher});

  ValueStream<EthicalViolationResponseModel> get getFileData =>
      dataFetcher.stream;

  /// Panggil API dengan request dan update stream
  Future<EthicalViolationResponseModel> call({
    required EthicalViolationRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      final result = handleSuccessWithReturn(resp);
      dataFetcher.add(result);
      return result;
    } catch (error, stackTrace) {
      log('EthicalViolation API error', error: error, stackTrace: stackTrace);
      final fallback = handleErrorWithReturn(error);
      dataFetcher.add(fallback);
      return fallback;
    }
  }

  @override
  EthicalViolationResponseModel handleSuccessWithReturn(
    EthicalViolationResponseModel data,
  ) {
    log(
      'EthicalViolation success: status=${data.status}, message=${data.statusMessage}',
    );
    ToastUtil.showShortToast('Load PPDS ✔');
    return data;
  }

  @override
  EthicalViolationResponseModel handleErrorWithReturn(dynamic error) {
    log('EthicalViolation error', error: error);
    ToastUtil.showShortToast('Load PPDS ❌');
    return EthicalViolationResponseModel(
      status: 0,
      statusMessage: 'Error',
      dataCount: 0,
      data: [],
      meta: null,
    );
  }
}
