import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/repository/model/epa_repository_konsulen/model_epa_repository.dart';


class ModelViewEpaRepository extends ChangeNotifier {
  final List<ModelEpaRepository> _departments = [
    ModelEpaRepository("Endoscopy"),
    ModelEpaRepository("Bedah"),
    ModelEpaRepository("Radiologi"),
    ModelEpaRepository("Kardiologi"),
    ModelEpaRepository("Urologi"),
    ModelEpaRepository("Ginekologi"),
    ModelEpaRepository("Anestesiologi"),
  ];

  List<ModelEpaRepository> _filtered;

  ModelViewEpaRepository() : _filtered = [] {
    // Initialize filtered list with all data
    _filtered = List.from(_departments);
  }

  List<ModelEpaRepository> get departments => _filtered;

  void search(String query) {
    if (query.isEmpty) {
      _filtered = List.from(_departments);
    } else {
      _filtered = _departments
          .where((dept) => dept.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }
}
