import 'package:flutter/foundation.dart';

class MiniCexScreenViewModel extends ChangeNotifier {
  List<Map<String, dynamic>> listCard = [
    {'id': 17, 'title': 'Mahasiswa Zamira Wasita'},
    {'id': 18, 'title': 'Mahasiswa Budi Santoso'},
    {'id': 19, 'title': 'Mahasiswa Clara Sari'},
  ];

  // Kalau mau, bisa tambahkan fetch API list card utama di sini
}
