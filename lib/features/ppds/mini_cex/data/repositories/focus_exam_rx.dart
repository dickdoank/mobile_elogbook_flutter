import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/ppds/mini_cex/model/focus_exam_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../services/focus_exam_api.dart';

final class FocusExamRx extends RxResponseInt<FocusExamResponseModel> {
  final api = FocusExamApi.instance;

  FocusExamRx({required super.empty, required super.dataFetcher});

  ValueStream<FocusExamResponseModel> get stream => dataFetcher.stream;

  Future<FocusExamResponseModel> call() async {
    try {
      final res = await api.call();
      return await handleSuccessWithReturn(res);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<FocusExamResponseModel> handleSuccessWithReturn(data) async {
    log('Focus Exam success');
    dataFetcher.add(data);
    // ToastUtil.showShortToast('Focus Exam success ✔');
    return data;
  }

  @override
  Future<FocusExamResponseModel> handleErrorWithReturn(error) async {
    log('Focus Exam error: $error');
    dataFetcher.addError(error);
    // ToastUtil.showShortToast('Focus Exam failed ❌');
    return FocusExamResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
