// lib/shared/firebase/fcm_service.dart
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final FlutterLocalNotificationsPlugin _fln = FlutterLocalNotificationsPlugin();

class FcmService {
  FcmService._();
  static final instance = FcmService._();

  bool _initialized = false;

  Future<void> initForegroundHandlers() async {
    if (_initialized) return;
    // Local notifications init (sekali saja)
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await _fln.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );

    // Listener pesan saat app foreground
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

  /// Ambil token (sekalian minta izin bila perlu, khususnya iOS / Android 13+)
  Future<String?> requestFcmToken() async {
    final fcm = FirebaseMessaging.instance;

    // iOS: minta permission
    if (Platform.isIOS) {
      await fcm.requestPermission(alert: true, badge: true, sound: true);
    }
    // (Android 13+ harus sudah declare POST_NOTIFICATIONS di Manifest)

    // Get token
    final token = await fcm.getToken();

    // Optional: handle refresh token
    fcm.onTokenRefresh.listen((newToken) {
      // TODO: update token ke server kalau perlu
    });

    // Optional: deep-link handlers dari notifikasi
    FirebaseMessaging.instance.getInitialMessage().then((msg) {
      if (msg != null) {
        // TODO: handle deep link dari msg.data
      }
    });
    FirebaseMessaging.onMessageOpenedApp.listen((msg) {
      // TODO: handle deep link dari msg.data
    });

    return token;
  }
}
