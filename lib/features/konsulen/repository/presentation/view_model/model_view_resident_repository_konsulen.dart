// model_view_resident_repository.dart
import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/repository/model/resident/resident_request_konsulen.dart';
import 'package:urolog/features/konsulen/repository/model/resident/resident_response_model_konsulen.dart';
import 'package:urolog/features/konsulen/repository/services/resident_konsulen_api.dart';

class ModelViewResidentRepositoryKonsulen extends ChangeNotifier {
  List<ResidentData> _residents = [];
  List<ResidentData> _filteredResidents = [];

  bool isLoading = false;
  String errorMessage = '';
  String _query = '';

  List<ResidentData> get residents =>
      _query.isEmpty ? _residents : _filteredResidents;

  Future<void> fetchResidents(int konsulenId) async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      final request = ResidentRequestKonsulen(konsulenId: konsulenId);
      final response = await ResidentKonsulenApi.instance.fetchResidents(
        request,
      );

      _residents = response.data!;
      _filteredResidents = [];
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void search(String query) {
    _query = query;
    if (query.isEmpty) {
      _filteredResidents = [];
    } else {
      _filteredResidents =
          _residents
              .where(
                (r) =>
                    r.nama?.toLowerCase().contains(query.toLowerCase()) ??
                    false,
              )
              .toList();
    }
    notifyListeners();
  }
}
