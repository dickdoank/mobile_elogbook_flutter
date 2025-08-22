import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/features/ppds/mini_cex/data/services/patient_type_api.dart';
import 'package:urolog/features/ppds/mini_cex/model/patient_type_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

final class PatientTypeRx extends RxResponseInt<PatientTypeResponseModel> {
  final api = PatientTypeApi.instance;

  PatientTypeRx({required super.empty, required super.dataFetcher});

  ValueStream<PatientTypeResponseModel> get stream => dataFetcher.stream;

  Future<PatientTypeResponseModel> call() async {
    try {
      final res = await api.call();
      return await handleSuccessWithReturn(res);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<PatientTypeResponseModel> handleSuccessWithReturn(data) async {
    log('Patient Type success');
    dataFetcher.add(data);
    ToastUtil.showShortToast('Patient Type success ✔');
    return data;
  }

  @override
  Future<PatientTypeResponseModel> handleErrorWithReturn(error) async {
    log('Patient Type error: $error');
    dataFetcher.addError(error);
    ToastUtil.showShortToast('Patient Type failed ❌');
    return PatientTypeResponseModel(
      status: 0,
      statusMessage: error.toString(),
      dataCount: 0,
      data: const [],
    );
  }
}
