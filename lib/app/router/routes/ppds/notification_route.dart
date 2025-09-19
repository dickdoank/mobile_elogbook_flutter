import 'package:go_router/go_router.dart';
import 'package:urolog/features/konsulen/notifikasi/presentation/view/notification_screen.dart';
import 'package:urolog/features/ppds/notifikasi/presentation/view/notification_screen.dart';

class NotificationRoute {
  static List<GoRoute> get routes {
    return [
      GoRoute(
        path: '/notification',
        name: 'notification', // Added name
        builder: (context, state) {
          return NotificationScreen();
        },
      ),
    ];
  }
}
