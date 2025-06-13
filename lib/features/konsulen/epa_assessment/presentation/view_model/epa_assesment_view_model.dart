import 'package:flutter/cupertino.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/child_item.dart';

class EpaAssesmentViewModel extends ChangeNotifier {
  final List<String> cardListItems = [
    'Active Assessment',
    'Accepted Assessment',
    'Rejected Assessment',
    'Expired Assessment',
  ];

  // Sample child data for each cardListItem, each with its own detailChildData
  final List<List<ChildItem>> cardListChildData = [
    [
      ChildItem(
        title: 'Active: Sample child 1',
        detailChildData: ['Active 1 - Detail A', 'Active 1 - Detail B'],
      ),
      ChildItem(
        title: 'Active: Sample child 2',
        detailChildData: ['Active 2 - Detail A', 'Active 2 - Detail B'],
      ),
      ChildItem(
        title: 'Active: Sample child 3',
        detailChildData: ['Active 3 - Detail A', 'Active 3 - Detail B'],
      ),
    ],
    [
      ChildItem(
        title: 'Accepted: Sample child 1',
        detailChildData: ['Accepted 1 - Detail A', 'Accepted 1 - Detail B'],
      ),
      ChildItem(
        title: 'Accepted: Sample child 2',
        detailChildData: ['Accepted 2 - Detail A', 'Accepted 2 - Detail B'],
      ),
      ChildItem(
        title: 'Accepted: Sample child 3',
        detailChildData: ['Accepted 3 - Detail A', 'Accepted 3 - Detail B'],
      ),
    ],
    [
      ChildItem(
        title: 'Rejected: Sample child 1',
        detailChildData: ['Rejected 1 - Detail A', 'Rejected 1 - Detail B'],
      ),
      ChildItem(
        title: 'Rejected: Sample child 2',
        detailChildData: ['Rejected 2 - Detail A', 'Rejected 2 - Detail B'],
      ),
      ChildItem(
        title: 'Rejected: Sample child 3',
        detailChildData: ['Rejected 3 - Detail A', 'Rejected 3 - Detail B'],
      ),
    ],
    [
      ChildItem(
        title: 'Expired: Sample child 1',
        detailChildData: ['Expired 1 - Detail A', 'Expired 1 - Detail B'],
      ),
      ChildItem(
        title: 'Expired: Sample child 2',
        detailChildData: ['Expired 2 - Detail A', 'Expired 2 - Detail B'],
      ),
      ChildItem(
        title: 'Expired: Sample child 3',
        detailChildData: ['Expired 3 - Detail A', 'Expired 3 - Detail B'],
      ),
    ],
  ];
}
