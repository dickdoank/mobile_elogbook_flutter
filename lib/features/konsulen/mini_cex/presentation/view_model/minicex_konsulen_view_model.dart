import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/mini_cex/data/services/minicex_konsulen_api.dart';
import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_response_model.dart';

class MiniCekKonsulenViewModel extends ChangeNotifier {
  final api = MiniCexKonsulenApi.instance;

  bool isLoading = false;
  MiniCekKonsulenResponseModel? response;

  Future<void> fetchMiniCekKonsulen() async {
    isLoading = true;
    notifyListeners();

    try {
      final req = MiniCekKonsulenRequestModel(); // default request sesuai API
      final res = await api.call(req);
      response = res;
    } catch (e) {
      debugPrint("Error fetchMiniCekKonsulen: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}

// import 'package:flutter/material.dart';
// import 'package:urolog/features/konsulen/mini_cex/data/services/minicex_konsulen_api.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_request_model.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_response_model.dart';

// class MiniCekKonsulenViewModel extends ChangeNotifier {
//   final api = MiniCexKonsulenApi.instance;

//   bool isLoading = false;
//   MiniCekKonsulenResponseModel? response;

//   Future<void> fetchMiniCekKonsulen() async {
//     isLoading = true;
//     notifyListeners();

//     try {
//       final req = MiniCekKonsulenRequestModel(); // default request sesuai API
//       final res = await api.call(req);
//       response = res;
//     } catch (e) {
//       debugPrint("Error fetchMiniCekKonsulen: $e");
//     }

//     isLoading = false;
//     notifyListeners();
//   }
// }
