import 'package:flutter/cupertino.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:urolog/features/ppds/research/model/research_response_index.dart';

class ResearchViewModel extends ChangeNotifier {
  Future<List<Datum>> loadResearchList() async {
    final String jsonString = await rootBundle.loadString(
      'lib/shared/mockup/ppds/research_list.json',
    );
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    final List<dynamic> dataList = jsonMap['data'];
    return dataList.map((item) => Datum.fromJson(item)).toList();
  }
}
