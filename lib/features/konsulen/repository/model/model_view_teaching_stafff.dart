import 'package:flutter/cupertino.dart';
import 'package:urolog/features/konsulen/repository/model/model_teaching_staff.dart';

class ModelViewTeachingStafff extends ChangeNotifier {
  final List<ModelTeachingStaff> _doctors = [
    ModelTeachingStaff(
      name: 'dr. Jonathan, Sp.u (K)',
      title: 'Konsulen Spesialis Urologi',
      hospital: 'RS. Cipto Mangun Kusumo',
      imageUrl: 'https://i.pravatar.cc/150?img=1',
    ),
    ModelTeachingStaff(
      name: 'dr. Wempy Supit, Sp.u (K)',
      title: 'Konsulen Spesialis Urologi',
      hospital: 'RS. Hermina',
      imageUrl: 'https://i.pravatar.cc/150?img=2',
    ),
    ModelTeachingStaff(
      name: 'dr. Bob Bachsinar, Sp.u',
      title: 'Konsulen Spesialis Urologi',
      hospital: 'RS. Bhayangkara',
      imageUrl: 'https://i.pravatar.cc/150?img=3',
    ),
  ];

  String _query = '';

  List<ModelTeachingStaff> get doctors => _query.isEmpty
      ? _doctors
      : _doctors
      .where((d) => d.name.toLowerCase().contains(_query.toLowerCase()))
      .toList();

  void search(String query) {
    _query = query;
    notifyListeners();
  }
}