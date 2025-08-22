import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';
import 'package:urolog/database/model/mini_cex/create_exam_request_model.dart';
import 'package:urolog/features/ppds/mini_cex/data/services/create_mini_cex_api.dart';
import 'package:urolog/features/ppds/mini_cex/model/create_mini_cex_response_model.dart';

final class CreateMiniCexRx extends RxResponseInt<CreateMiniCexResponseModel> {
  final api = CreateMiniCexApi.instance;

  CreateMiniCexRx({required super.empty, required super.dataFetcher});

  ValueStream<CreateMiniCexResponseModel> get stream => dataFetcher.stream;

  Future<CreateMiniCexResponseModel> call(CreateExamRequestModel req) async {
    try {
      final res = await api.call(req);
      return await handleSuccessWithReturn(res);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<CreateMiniCexResponseModel> handleSuccessWithReturn(data) async {
    log('CreateMiniCex success');
    dataFetcher.add(data);
    ToastUtil.showShortToast('Create Mini-CEX success ✔');
    return data;
  }

  @override
  Future<CreateMiniCexResponseModel> handleErrorWithReturn(error) async {
    log('CreateMiniCex error: $error');
    dataFetcher.addError(error);
    ToastUtil.showShortToast('Create Mini-CEX failed ❌');
    return CreateMiniCexResponseModel.empty(); // sediakan empty() di model
  }
}
