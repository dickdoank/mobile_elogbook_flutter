import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/konsulen/research/presentation/model/research_response_model.dart';
import '../../data/repositories/research_rx.dart';

class ResearchViewModelKonsulen extends ChangeNotifier {
  final _subject = BehaviorSubject<ResearchResponseModel>();

  bool _loading = false;
  String? _error;
  ResearchResponseModel _resp = ResearchResponseModel(
    status: 0,
    statusMessage: 'Empty',
    dataCount: 0,
    data: [],
  );

  bool get isLoading => _loading;
  String? get error => _error;
  ResearchResponseModel get response => _resp;

  List<ResearchDataModel> get items => _resp.data;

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
    _rx.researchStream.listen(
      (r) {
        _resp = r;
        notifyListeners();
        for (var item in r.data) {
          debugPrint(
            "DEBUG >> ${item.agentOfChangeName} "
            "status: ${item.latestHistoryStatusName}",
          );
        }
      },
      onError: (e) {
        _error = e.toString();
        notifyListeners();
      },
    );
  }

  Future<void> fetchResearch(int konsulenId) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final r = await _rx.call(konsulenId);
      _resp = r;
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _subject.close();
    super.dispose();
  }
}
