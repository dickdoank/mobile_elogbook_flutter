import 'package:flutter/foundation.dart';
import 'package:urolog/features/konsulen/mini_cex/model/mini_cex_expand_dua_model.dart';

class MiniCexExpandDuaViewModel extends ChangeNotifier {
  MiniCexExpandDuaModel? data;
  bool isLoading = false;

  Future<void> fetchExpandDua(int ujianId) async {
    isLoading = true;
    notifyListeners();

    // TODO: Panggil API ujian/show dengan ujianId
    await Future.delayed(const Duration(seconds: 1));

    // Dummy data sementara
    data = MiniCexExpandDuaModel(
      id: ujianId,
      namaUjian: "Exam $ujianId",
      penilaian: [
        Penilaian(
          id: 101,
          nama: "History Taking",
          deskripsi: "Desc",
          nilai: "B",
        ),
        Penilaian(
          id: 102,
          nama: "Physical Exam",
          deskripsi: "Desc",
          nilai: "A",
        ),
      ],
    );

    isLoading = false;
    notifyListeners();
  }
}
