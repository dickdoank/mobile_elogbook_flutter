import 'package:rxdart/rxdart.dart';
import 'package:urolog/features/konsulen/research/response/research_detail_response_konsulen.dart';

class ResearchDetailRxKonsulen {
  final _isLoading = BehaviorSubject<bool>.seeded(false);
  final _data = BehaviorSubject<ResearchDetailResponseKonsulen?>();
  final _error = BehaviorSubject<String?>.seeded(null);

  Stream<bool> get isLoading => _isLoading.stream;
  Stream<ResearchDetailResponseKonsulen?> get data => _data.stream;
  Stream<String?> get error => _error.stream;

  void setLoading(bool value) => _isLoading.add(value);
  void setData(ResearchDetailResponseKonsulen value) => _data.add(value);
  void setError(String value) => _error.add(value);

  void dispose() {
    _isLoading.close();
    _data.close();
    _error.close();
  }
}
