import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/konsulen/research/presentation/model/research_response_model.dart';
import '../../data/repositories/research_rx.dart';

class ResearchViewModelKonsulen extends ChangeNotifier {
  final _subject = BehaviorSubject<ResearchResponseModel>();

  // global response (optional)
  ResearchResponseModel _resp = ResearchResponseModel(
    status: 0,
    statusMessage: 'Empty',
    dataCount: 0,
    data: [],
  );

  // per-section lists
  List<ResearchDataModel> activeItems = [];
  List<ResearchDataModel> completedItems = [];

  // per-section loading & error
  bool loadingActive = false;
  bool loadingCompleted = false;
  String? errorActive;
  String? errorCompleted;

  late final ResearchRx _rx = ResearchRx(
    empty: ResearchResponseModel(
      status: 0,
      statusMessage: 'Empty',
      dataCount: 0,
      data: [],
    ),
    dataFetcher: _subject,
  );

  ResearchViewModelKonsulen() {
    // Optional: listen to stream if you want auto update via dataFetcher
    _rx.researchStream.listen(
      (r) {
        _resp = r;
        notifyListeners();
      },
      onError: (e) {
        // nothing here — we handle errors per-call
      },
    );
  }

  /// Fetch active list (calls research/konsulen-active)
  Future<void> fetchActive(int konsulenId) async {
    if (loadingActive) return;
    loadingActive = true;
    errorActive = null;
    notifyListeners();

    try {
      final r = await _rx.call(konsulenId, completed: false);
      activeItems = r.data;
      // debug
      if (kDebugMode) {
        for (var it in r.data) {
          debugPrint(
            "ACTIVE >> id:${it.id} agent:${it.agentOfChangeName} status:${it.latestHistoryStatusName}",
          );
        }
      }
    } catch (e) {
      errorActive = e.toString();
      debugPrint("ERROR fetchActive: $e");
    } finally {
      loadingActive = false;
      notifyListeners();
    }
  }

  /// Fetch completed list (calls research/konsulen-complete)
  Future<void> fetchCompleted(int konsulenId) async {
    if (loadingCompleted) return;
    loadingCompleted = true;
    errorCompleted = null;
    notifyListeners();

    try {
      final r = await _rx.call(konsulenId, completed: true);
      completedItems = r.data;
      // debug
      if (kDebugMode) {
        for (var it in r.data) {
          debugPrint(
            "COMPLETED >> id:${it.id} agent:${it.agentOfChangeName} status:${it.latestHistoryStatusName}",
          );
        }
      }
    } catch (e) {
      errorCompleted = e.toString();
      debugPrint("ERROR fetchCompleted: $e");
    } finally {
      loadingCompleted = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _subject.close();
    super.dispose();
  }
}
