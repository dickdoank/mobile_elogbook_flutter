import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/repository_ppds/resident_ppds_request_model.dart';

import 'package:urolog/features/ppds/repository/data/services/resident_ppds_api.dart';
import 'package:urolog/features/ppds/repository/model/resident_model_response.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class ResidentPpdsRx extends RxResponseInt<ResidentPpdsResponseModel> {
  final api = ResidentPpdsApi.instance;

  ResidentPpdsRx({required super.empty, required super.dataFetcher});

  ValueStream<ResidentPpdsResponseModel> get getFileData => dataFetcher.stream;

  Future<ResidentPpdsResponseModel> call({
    required ResidentPpdsRequestModel request,
  }) async {
    try {
      final resp = await api.call(request);
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<ResidentPpdsResponseModel> handleSuccessWithReturn(data) async {
    log('Status Log success');
    final ResidentPpdsResponseModel response = data;
    // ToastUtil.showShortToast('Load StatusLog success ✔');
    return response;
  }

  @override
  Future<ResidentPpdsResponseModel> handleErrorWithReturn(error) async {
    // ToastUtil.showShortToast('Load StatusLog failed ❌');

    return ResidentPpdsResponseModel(
      status: 0,
      statusMessage: error.toString(),
    );
  }
}
