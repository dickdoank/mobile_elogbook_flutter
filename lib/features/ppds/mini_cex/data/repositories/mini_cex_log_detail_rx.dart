import 'dart:developer';
import 'package:rxdart/streams.dart';
import 'package:urolog/database/model/mini_cex/mini_cex_log_detail_request_model.dart';
import 'package:urolog/features/ppds/mini_cex/model/mini_cex_detail_log_response_model.dart';
import 'package:urolog/shared/networks/rx_base.dart';
import 'package:urolog/utils/toast.dart';
import '../services/mini_cex_log_detail_api.dart';

final class MiniCexLogDetailRx
    extends RxResponseInt<MiniCexLogDetailResponseModel> {
  final api = MiniCexLogDetailApi.instance;

  MiniCexLogDetailRx({required super.empty, required super.dataFetcher});

  // (opsional) spesifikin tipe genericnya
  ValueStream<MiniCexLogDetailResponseModel> get getFileData =>
      dataFetcher.stream;

  Future<MiniCexLogDetailResponseModel> call({required String slug}) async {
    try {
      final req = MiniCexLogDetailRequestModel(
        slug: slug,
        showRelatedData: true,
        additionalRelations: const [
          "levelOfComplexity.rate",
          "satisfying.rate",
          "pasien.type",
          "penilaian.nilai",
          "penilaian.itemPenilaian",
        ],
      );

      final data = await api.call(req);
      return await handleSuccessWithReturn(data);
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  Future<MiniCexLogDetailResponseModel> handleSuccessWithReturn(data) async {
    log('MiniCexLogDetailRx success');
    final MiniCexLogDetailResponseModel response = data;
    // ToastUtil.showShortToast('Load detail log practic success ✔');
    return response;
  }

  @override
  Future<MiniCexLogDetailResponseModel> handleErrorWithReturn(error) async {
    // ToastUtil.showShortToast('Load detail log practic failed ❌');

    return MiniCexLogDetailResponseModel(
      status: 0,
      statusMessage: error.toString(),

      data: MiniCexLogResponseData.empty(),
    );
  }
}
