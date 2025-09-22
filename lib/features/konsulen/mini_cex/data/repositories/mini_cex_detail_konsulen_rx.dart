// import 'dart:developer';
// import 'package:rxdart/streams.dart';
// import 'package:urolog/features/konsulen/mini_cex/data/services/mini_cex_detail_konsulen_api.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/detail_mini_cex/minicex_detail_konsulen_request_model.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/detail_mini_cex/minicex_detail_konsulen_response_model.dart';
// import 'package:urolog/shared/networks/rx_base.dart';
// import 'package:urolog/utils/toast.dart';

// /// RX wrapper untuk MiniCex Detail Konsulen
// final class MiniCexDetailKonsulenRx
//     extends RxResponseInt<MiniCexDetailKonsulenResponseModel> {
//   final api = MiniCexDetailKonsulenApi.instance;

//   MiniCexDetailKonsulenRx({required super.empty, required super.dataFetcher});

//   ValueStream<MiniCexDetailKonsulenResponseModel> get getDetailData =>
//       dataFetcher.stream;

//   Future<MiniCexDetailKonsulenResponseModel> call({
//     required MiniCexDetailKonsulenRequestModel request,
//   }) async {
//     try {
//       final resp = await api.call(request);
//       return handleSuccessWithReturn(resp)
//           as MiniCexDetailKonsulenResponseModel;
//     } catch (error, stackTrace) {
//       log(
//         'MiniCexDetailKonsulen API call error',
//         error: error,
//         stackTrace: stackTrace,
//       );
//       return handleErrorWithReturn(error) as MiniCexDetailKonsulenResponseModel;
//     }
//   }

//   @override
//   dynamic handleSuccessWithReturn(data) {
//     final MiniCexDetailKonsulenResponseModel response = data;
//     log(
//       'MiniCexDetailKonsulen success: status=${response.status}, message=${response.statusMessage}',
//     );
//     ToastUtil.showShortToast('Load MiniCex Detail ✔');
//     return response;
//   }

//   @override
//   dynamic handleErrorWithReturn(dynamic error) {
//     log('MiniCexDetailKonsulen error', error: error);
//     ToastUtil.showShortToast('Load MiniCex Detail ❌');

//     return MiniCexDetailKonsulenResponseModel(
//       status: 0,
//       statusMessage: 'Error',
//       dataCount: 0,
//       data: MiniCexDetailData.empty(),
//     );
//   }
// }
