import 'dart:developer';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../../model/epa_detail_model.dart';
import '../services/epa_detail_api.dart';

final class EpaDetailRx extends RxResponseInt<List<MahasiswaDetail>> {
  final api = EpaDetailApi.instance;

  EpaDetailRx({required super.empty, required super.dataFetcher});

  ValueStream<List<MahasiswaDetail>> get stream => dataFetcher.stream;

  Future<List<MahasiswaDetail>> call({
    required Map<String, dynamic> request,
  }) async {
    try {
      final resp = await api.call(request);
      return await handleSuccessWithReturn(resp);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<List<MahasiswaDetail>> handleSuccessWithReturn(data) async {
    log('EpaDetail success');
    ToastUtil.showShortToast('Load Detail success ✔');
    return data;
  }

  @override
  Future<List<MahasiswaDetail>> handleErrorWithReturn(error) async {
    ToastUtil.showShortToast('Load Detail failed ❌');
    return [];
  }
}
