import 'package:intl/intl.dart';
import 'package:urolog/features/konsulen/research/data/repositories/research_detail_rx_konsulen.dart';
import 'package:urolog/features/konsulen/research/data/services/research_detail_api_konsulen.dart';
import 'package:urolog/features/konsulen/research/presentation/model/approve_research_response.dart';
import 'package:urolog/features/konsulen/research/presentation/model/research_detail_request_konsulen.dart';

class ResearchDetailViewModelKonsulen {
  final rx = ResearchDetailRxKonsulen();

  /// Load detail research
  Future<void> loadDetail(int researchId) async {
    rx.setLoading(true);
    try {
      final response = await ResearchDetailApiKonsulen.instance
          .fetchResearchDetail(
            request: ResearchDetailRequestKonsulen(researchId: researchId),
          );
      rx.setData(response);
    } catch (e) {
      rx.setError(e.toString());
    } finally {
      rx.setLoading(false);
    }
  }

  /// Approve research step
  Future<bool> approveResearch({
    required int historyId,
    String? desc,
    required int researchId,
    required int stepStatusId,
    required String tanggalWaktu,
  }) async {
    try {
      rx.setLoading(true);

      final formattedDate = DateFormat(
        "yyyy-MM-dd HH:mm:ss",
      ).format(DateTime.now());

      final ApproveResearchResponse response = await ResearchDetailApiKonsulen
          .instance
          .approveResearch(
            historyId: historyId,
            stepStatusId: 18, // fixed sesuai requirement
            tanggalWaktu: formattedDate,
            desc: desc ?? "Approved by Konsulen",
          );

      if (response.success) {
        // refresh detail agar UI update otomatis
        await loadDetail(researchId);
      }

      return response.success;
    } catch (e) {
      rx.setError(e.toString());
      return false;
    } finally {
      rx.setLoading(false);
    }
  }

  void dispose() => rx.dispose();
}
