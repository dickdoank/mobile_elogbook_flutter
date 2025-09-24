import 'dart:developer';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/konsulen/ethical_violation/data/services/violation_api.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/violation_request_model.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/violation_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class ViolationRx extends RxResponseInt<ViolationResponseModel> {
  final ViolationApi api = ViolationApi.instance;

  ViolationRx({required super.empty, required super.dataFetcher});

  ValueStream<ViolationResponseModel> get getData => dataFetcher.stream;

  Future<ViolationResponseModel> call({
    required ViolationRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      final result = handleSuccessWithReturn(resp);
      dataFetcher.add(result);
      return result;
    } catch (error, stackTrace) {
      log('Violation API error', error: error, stackTrace: stackTrace);
      final fallback = handleErrorWithReturn(error);
      dataFetcher.add(fallback);
      return fallback;
    }
  }

  @override
  ViolationResponseModel handleSuccessWithReturn(ViolationResponseModel data) {
    log(
      'Violation success: status=${data.status}, message=${data.statusMessage}',
    );
    ToastUtil.showShortToast('Submission ✔');
    return data;
  }

  @override
  ViolationResponseModel handleErrorWithReturn(dynamic error) {
    log('Violation error', error: error);
    ToastUtil.showShortToast('Submission ❌');
    return ViolationResponseModel(status: 0, statusMessage: 'Error');
  }
}
