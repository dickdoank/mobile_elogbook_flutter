import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/research/research_reqeust_model.dart';
import 'package:urolog/features/ppds/research/model/research_list_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';

import '../../../../../database/model/epa_assesment/log_practice_detail_request_model.dart';
import '../../model/log_practice_detail_response_model.dart';
import '../services/log_practical_detail_api.dart';

final class LogPracticalDetailRx
    extends RxResponseInt<LogPracticeDetailResponseModel> {
  final api = LogPracticalDetailApi.instance;

  LogPracticalDetailRx({required super.empty, required super.dataFetcher});

  // (opsional) spesifikin tipe genericnya
  ValueStream<LogPracticeDetailResponseModel> get getFileData =>
      dataFetcher.stream;

  Future<LogPracticeDetailResponseModel> call({required int logId}) async {
    try {
      final req = PracticalActivitiesDetailRequestModel(
        idLogKegiatanPraktik: logId,
        showRelatedData: true,
        additionalRelations: const [
          "rating.rate",
          "mahasiswaPraktik.mahasiswa",
          "tindakan.group",
          "tindakan",
          "tindakan.group",
          "rating",
          "konsulen",
        ],
        showFullPathUrl: true,
      );

      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<LogPracticeDetailResponseModel> handleSuccessWithReturn(data) async {
    log('LogPracticalDetailRx success');
    final LogPracticeDetailResponseModel response = data;
    ToastUtil.showShortToast('Load detail log practic success ✔');
    return response;
  }

  @override
  Future<LogPracticeDetailResponseModel> handleErrorWithReturn(error) async {
    ToastUtil.showShortToast('Load detail log practic failed ❌');

    return LogPracticeDetailResponseModel(
      status: 0,
      statusMessage: error.toString(),

      data: LogPracticeDetailDataResponse.empty(),
    );
  }
}
