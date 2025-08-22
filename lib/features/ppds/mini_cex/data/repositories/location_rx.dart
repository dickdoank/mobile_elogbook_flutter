import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/ppds/mini_cex/data/services/location_api.dart';
import 'package:urolog/features/ppds/mini_cex/model/focus_exam_response_model.dart';
import 'package:urolog/features/ppds/mini_cex/model/location_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../services/focus_exam_api.dart';

final class LocationRx extends RxResponseInt<LocationResponseModel> {
  final api = LocationApi.instance;

  LocationRx({required super.empty, required super.dataFetcher});

  ValueStream<LocationResponseModel> get stream => dataFetcher.stream;

  Future<LocationResponseModel> call() async {
    try {
      final res = await api.call();
      return await handleSuccessWithReturn(res);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<LocationResponseModel> handleSuccessWithReturn(data) async {
    log('Location success');
    dataFetcher.add(data);
    ToastUtil.showShortToast('Location success ✔');
    return data;
  }

  @override
  Future<LocationResponseModel> handleErrorWithReturn(error) async {
    log('Location error: $error');
    dataFetcher.addError(error);
    ToastUtil.showShortToast('Location failed ❌');
    return LocationResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
