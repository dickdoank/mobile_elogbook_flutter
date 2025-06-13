import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/epa_assesment_view_model.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/card_list_accordion_view.dart';

class EpaAssessment extends StatelessWidget {
  const EpaAssessment({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EpaAssesmentViewModel(),
      child: const _EpaAssessmentBody(),
    );
  }
}

class _EpaAssessmentBody extends StatelessWidget {
  const _EpaAssessmentBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<EpaAssesmentViewModel>();

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('EPA Assessment'),
      ),
      child: SafeArea(
        child: Column(
          children: [
            CardListAccordionSection(
              items: vm.cardListItems,
              childData: vm.cardListChildData,
            ),
          ],
        ),
      ),
    );
  }
}
