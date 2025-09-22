// import 'package:flutter/material.dart';
// import 'package:urolog/features/konsulen/mini_cex/data/services/minicex_expand_konsulen_api.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/mini_cex_expand_konsulen_response_model.dart';

// class MiniCexExpandKonsulenViewModel extends ChangeNotifier {
//   final api = MiniCexExpandKonsulenApi.instance;

//   bool isLoading = false;
//   MiniCexExpandKonsulenResponseModel? response;

//   Future<void> fetchExpandData({required String idListCard}) async {
//     isLoading = true;
//     notifyListeners();

//     try {
//       final res = await api.call(idListCard);
//       response = res;
//     } catch (e) {
//       debugPrint("Error fetchExpandData: $e");
//     }

//     isLoading = false;
//     notifyListeners();
//   }
// }
