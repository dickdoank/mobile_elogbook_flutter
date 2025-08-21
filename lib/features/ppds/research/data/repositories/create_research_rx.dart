// import 'dart:developer';
// import 'package:rxdart/streams.dart';
// import 'package:urolog/database/model/research/create_research_request_model.dart';
// import 'package:urolog/features/ppds/research/data/services/create_research_api.dart';

// import 'package:urolog/features/ppds/research/model/create_research_response_model.dart';
// import 'package:urolog/shared/networks/rx_base.dart';
// import 'package:urolog/utils/toast.dart';

// final class CreateResearchRx
//     extends RxResponseInt<CreateResearchResponseModel> {
//   final api = CreateResearchApi.instance; // ← ganti dari ResearchListApi

//   CreateResearchRx({required super.empty, required super.dataFetcher});

//   ValueStream<CreateResearchResponseModel> get getFileData =>
//       dataFetcher.stream;

//   Future<CreateResearchResponseModel> call({
//     required int konsulenId,
//     required String name,
//     required String inisiateDate,
//     required String fileLink,
//   }) async {
//     try {
//       final req = CreateResearchRequestModel(
//         konsulenId: konsulenId,
//         nama: name,
//         inisiateDate: inisiateDate,
//         fileLink: fileLink,
//       );

//       final data = await api.call(req);
//       return await handleSuccessWithReturn(data);
//     } catch (error) {
//       return await handleErrorWithReturn(error);
//     }
//   }

//   @override
//   Future<CreateResearchResponseModel> handleSuccessWithReturn(data) async {
//     log('CreateResearchRx success');
//     final CreateResearchResponseModel response = data;
//     ToastUtil.showShortToast('Create research success ✔');
//     return response;
//   }

//   @override
//   Future<CreateResearchResponseModel> handleErrorWithReturn(error) async {
//     ToastUtil.showShortToast('Create research failed ❌');
//     // Jika ingin mem-push error ke stream:
//     // dataFetcher.addError(error);
//     // dan tetap return empty agar tanda tangan fungsi terpenuhi.
//     return CreateResearchResponseModel(
//       status: 0,
//       statusMessage: error.toString(),

//       data: null,
//     );
//   }
// }
