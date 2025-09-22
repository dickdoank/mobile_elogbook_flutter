import 'package:flutter/foundation.dart';
import 'package:urolog/features/konsulen/mini_cex/model/mini_cex_expand_satu_model.dart';

class MiniCexExpandSatuViewModel extends ChangeNotifier {
  List<MiniCexExpandSatuModel> data = [];
  bool isLoading = false;

  Future<void> fetchExpandSatu(String cardID, String konsulenId) async {
    isLoading = true;
    notifyListeners();

    // TODO: Panggil API mahasiswa dengan idListCard
    await Future.delayed(const Duration(seconds: 1));

    // Dummy data sementara
    data = [
      MiniCexExpandSatuModel(
        id: 17,
        nama: "Zamira Wasita",
        ujian: [
          Ujian(id: 14, namaUjian: "Exam 1", desc: "Desc 1", slug: "slug-1"),
          Ujian(id: 15, namaUjian: "Exam 2", desc: "Desc 2", slug: "slug-2"),
        ],
      ),
    ];

    isLoading = false;
    notifyListeners();
  }
}
