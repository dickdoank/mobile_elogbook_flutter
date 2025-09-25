import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ViolationViewModel extends ChangeNotifier {
  bool isLoading = false;
  bool isSuccess = false;
  String? errorMessage;

  Future<void> submit({
    required String mahasiswaId,
    required File feedbackFile,
    required String notes,
    required DateTime recorderDate,
  }) async {
    isLoading = true;
    isSuccess = false;
    errorMessage = null;
    notifyListeners();

    try {
      final uri = Uri.parse("https://your-api-url.com/violations"); // ganti sesuai endpoint
      final request = http.MultipartRequest("POST", uri);

      request.fields['mahasiswaId'] = mahasiswaId;
      request.fields['notes'] = notes;
      request.fields['recorderDate'] = recorderDate.toIso8601String();

      request.files.add(await http.MultipartFile.fromPath(
        'feedbackFile',
        feedbackFile.path,
      ));

      final response = await request.send();
      final statusCode = response.statusCode;

      if (statusCode == 200) {
        isSuccess = true;
      } else {
        errorMessage = "Gagal submit: $statusCode";
      }
    } catch (e) {
      errorMessage = "Error: $e";
    }

    isLoading = false;
    notifyListeners();
  }
}

// // lib/features/konsulen/ethical_violation/presentation/viewmodel/violation_viewmodel.dart
// import 'dart:io';
// import 'package:flutter/foundation.dart';
// import 'package:intl/intl.dart';
// import 'package:urolog/features/konsulen/ethical_violation/data/repositories/violation_rx.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/violation_request_model.dart';
//
// class ViolationViewModel extends ChangeNotifier {
//   final ViolationRx _rx = ViolationRx();
//
//   bool isLoading = false;
//   String? errorMessage;
//   bool isSuccess = false;
//
//   ViolationViewModel() {
//     _rx.loadingStream.listen((loading) {
//       isLoading = loading;
//       notifyListeners();
//     });
//
//     _rx.responseStream.listen((response) {
//       if (response != null) {
//         isSuccess = response.success;
//         notifyListeners();
//       }
//     });
//
//     _rx.errorStream.listen((error) {
//       if (error != null) {
//         errorMessage = error;
//         notifyListeners();
//       }
//     });
//   }
//
//   Future<void> submit({
//     required String mahasiswaId,
//     required File feedbackFile,
//     required String notes,
//     required DateTime recorderDate,
//   }) async {
//     final dateNow = DateFormat("yyyy-MM-dd").format(recorderDate);
//     final request = ViolationRequestModel(
//       mahasiswaId: mahasiswaId,
//       recordDate: dateNow,
//       notes: notes,
//       feedbackFile: feedbackFile,
//     );
//
//     await _rx.submitViolation(request);
//   }
//
//   @override
//   void dispose() {
//     _rx.dispose();
//     super.dispose();
//   }
// }
