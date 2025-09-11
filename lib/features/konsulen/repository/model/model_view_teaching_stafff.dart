import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/repository/model/teaching_staff_request.dart';
import 'package:urolog/features/konsulen/repository/model/teaching_staff_response_model.dart';
import 'package:urolog/features/konsulen/repository/services/teaching_staff_konsulen_api.dart';

class ModelViewTeachingStafff extends ChangeNotifier {
  List<DataKonsulenResponseTeaching> _doctors = [];
  List<DataKonsulenResponseTeaching> _filteredDoctors = [];

  List<DataKonsulenResponseTeaching> get doctors =>
      _filteredDoctors.isEmpty ? _doctors : _filteredDoctors;

  bool isLoading = false;
  String errorMessage = '';

  /// Fetch Teaching Staff dari API
  Future<void> fetchTeachingStaff(TeachingStaffRequest requestData) async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      final response = await TeachingStaffKonsulenApi.instance.call(
        requestData,
      );

      _doctors = response.data ?? [];
      _filteredDoctors = [];
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Search filter (by nama atau spesialisasi)
  void search(String query) {
    if (query.isEmpty) {
      _filteredDoctors = [];
    } else {
      _filteredDoctors =
          _doctors
              .where(
                (doc) =>
                    (doc.nama?.toLowerCase().contains(query.toLowerCase()) ??
                        false) ||
                    (doc.spesialisasi?.toLowerCase().contains(
                          query.toLowerCase(),
                        ) ??
                        false),
              )
              .toList();
    }
    notifyListeners();
  }
}
