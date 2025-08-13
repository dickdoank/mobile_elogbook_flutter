import 'package:go_router/go_router.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/approve_assessment_screen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_epa_screen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view/filled_approve_assessment_screen.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/approve_mini_cex_screen.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/mini_cex_screen.dart';
import 'package:urolog/features/konsulen/notifikasi/presentation/view/notification_screen.dart';
import 'package:urolog/features/konsulen/research/presentation/view/research_detail_screen_konsulen.dart';
import 'package:urolog/features/konsulen/research/presentation/view/research_screen_konsulen.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_detail_screen.dart';
import 'package:urolog/features/ppds/research/model/research_response_index.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_list.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_screen.dart';

class NotificationKonsulenRoute {
  static List<GoRoute> get routes {
    return [
      GoRoute(
        path: '/notification_konsulen',
        name: 'notification_konsulen', // Added name
        builder: (context, state) {
          return NotificationScreen();
        },
      ),
    ];
  }
}
