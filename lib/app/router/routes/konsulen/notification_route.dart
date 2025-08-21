import 'package:go_router/go_router.dart';
import 'package:urolog/features/konsulen/notifikasi/presentation/view/notification_screen.dart';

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
