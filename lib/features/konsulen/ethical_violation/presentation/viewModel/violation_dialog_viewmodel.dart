import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/konsulen/ethical_violation/data/repositories/violation_rx.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/violation_request_model.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/violation_response_model.dart';

class ViolationDialogViewModel extends ChangeNotifier {
  final ViolationRx rx = ViolationRx(
    empty: ViolationResponseModel(),
    dataFetcher: BehaviorSubject<ViolationResponseModel>(),
  );

  bool isLoading = false;

  Future<ViolationResponseModel?> submitViolation({
    required String mahasiswaId,
    required DateTime recorderDate,
    required String notes,
    required String audioPath,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      final request = ViolationRequestModel(
        mahasiswaId: mahasiswaId,
        recorderDate: recorderDate,
        notes: notes,
        audioPath: audioPath,
      );

      final result = await rx.call(request: request);
      return result;
    } catch (e) {
      debugPrint("❌ Violation submit error: $e");
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
