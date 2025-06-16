import 'package:flutter/cupertino.dart';
import 'package:urolog/features/konsulen/repository/model/resident/model_resident_repository.dart';

class ModelViewResidentRepository extends ChangeNotifier {
  final List<ModelResidentRepository> _doctors = [
    ModelResidentRepository(
      name: 'dr. Jonathan, Sp.u (K)',
      title: 'Konsulen Spesialis Urologi',
      hospital: 'RS. Cipto Mangun Kusumo',
      imageUrl: 'https://i.pravatar.cc/150?img=1',
    ),
    ModelResidentRepository(
      name: 'dr. Wempy Supit, Sp.u (K)',
      title: 'Konsulen Spesialis Urologi',
      hospital: 'RS. Hermina',
      imageUrl: 'https://i.pravatar.cc/150?img=2',
    ),
    ModelResidentRepository(
      name: 'dr. Bob Bachsinar, Sp.u',
      title: 'Konsulen Spesialis Urologi',
      hospital: 'RS. Bhayangkara',
      imageUrl: 'https://i.pravatar.cc/150?img=3',
    ),
  ];

  String _query = '';

  List<ModelResidentRepository> get doctors => _query.isEmpty
      ? _doctors
      : _doctors
      .where((d) => d.name.toLowerCase().contains(_query.toLowerCase()))
      .toList();

  void search(String query) {
    _query = query;
    notifyListeners();
  }
}