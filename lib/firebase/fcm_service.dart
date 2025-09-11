// lib/shared/firebase/fcm_service.dart
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

final FlutterLocalNotificationsPlugin _fln = FlutterLocalNotificationsPlugin();

class FcmService {
  FcmService._();
  static final instance = FcmService._();

  bool _initialized = false;

  Future<void> initForegroundHandlers() async {
    if (_initialized) return;

    // Init local notif
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await _fln.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );

    // Listener pesan foreground
    FirebaseMessaging.onMessage.listen((msg) async {
      final n = msg.notification;
      if (n != null) {
        await _fln.show(
          n.hashCode,
          n.title,
          n.body,
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'default_channel',
              'General',
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: DarwinNotificationDetails(),
          ),
          payload: msg.data.toString(),
        );
      }
    });

    _initialized = true;
  }

  Future<String?> requestFcmToken() async {
    final fcm = FirebaseMessaging.instance;

    // Biar auto init aktif
    await fcm.setAutoInitEnabled(true);

    // 1) Minta izin (wajib iOS)
    if (Platform.isIOS) {
      final settings = await fcm.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        // opsional flags lain...
      );

      // Kalau user menolak, jangan lanjut ambil token
      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        debugPrint('[FCM] iOS notification permission DENIED');
        return null;
      }

      // 2) Di iOS: pastikan APNs token sudah ada
      final apnsToken = await fcm.getAPNSToken();

      if (apnsToken == null) {
        // Biasanya null di SIMULATOR, atau app belum register ke APNs
        debugPrint(
          '[FCM] APNs token NULL (simulator / belum ready). Skip getToken()',
        );
        return null;
      }
    }

    // 3) Ambil FCM token (aman untuk Android & iOS real device)
    final token = await fcm.getToken();

    // 4) (Opsional) dengarkan refresh token
    fcm.onTokenRefresh.listen((newToken) {
      // TODO: kirim ke server kalau perlu
      debugPrint('[FCM] onTokenRefresh: $newToken');
    });

    return token;
  }
}
