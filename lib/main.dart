// Firebase background handler
import 'dart:io';

// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:path_provider/path_provider.dart';

import 'package:provider/provider.dart';
import 'package:urolog/app/constants/custome_theme.dart';
import 'package:urolog/app/localization/app_localization.dart';
import 'package:urolog/app/provider/current_data.dart';
import 'package:urolog/app/provider/register/register_provider.dart';
import 'package:urolog/app/router/app_router.dart';
import 'package:urolog/database/model/konsulen/konsulen_response_model.dart';
import 'package:urolog/features/auth/model/local/login_local_model.dart';
import 'package:urolog/firebase_options.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/helper_methods.dart';

// Future<void> backgroundHandler(RemoteMessage message) async {
//   // Handle background notifications here (if necessary)
//   if (kDebugMode) {
//     print("Handling background message: ${message.messageId}");
//   }
// }

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeApp();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await _initLocalNotifications();
  runApp(MyApp());
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // TODO: bisa log / simpan payload di sini
}

final _fln = FlutterLocalNotificationsPlugin();

Future<void> _initLocalNotifications() async {
  const android = AndroidInitializationSettings('@mipmap/ic_launcher');
  const ios = DarwinInitializationSettings();
  await _fln.initialize(
    const InitializationSettings(android: android, iOS: ios),
  );
}

Future<void> initializeApp() async {
  await initializeHive();
  await GetStorage.init();
  await diSetup();
  AppRouter.setupRouter();

  initiInternetChecker();

  DioSingleton.instance.create();
}

Future<void> initializeHive() async {
  Directory appDocDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocDir.path);
  Hive.registerAdapter(LoginLocalModelAdapter());
  Hive.registerAdapter(KonsulenResponseAdapter());
  // Hive.registerAdapter(ResearchResponseIndexAdapter());
  await Hive.openBox('hive_app');
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    rotation();
    setInitValue();

    return MultiProvider(
      providers: providers,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, t) async {
          showMaterialDialog(context);
        },
        child: const UtillScreenMobile(),
      ),
    );
  }
}

class UtillScreenMobile extends StatelessWidget {
  const UtillScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, _) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (_, _) async {
            showMaterialDialog(context);
          },
          child: Consumer<CurrentData>(
            builder: (context, provider, child) {
              return MaterialApp.router(
                routerConfig: AppRouter.router,
                debugShowCheckedModeBanner: false,
                theme: ThemeData(
                  primarySwatch: CustomTheme.kToDark,
                  textTheme: GoogleFonts.poppinsTextTheme(
                    Theme.of(context).textTheme,
                  ),
                  useMaterial3: false,
                ),
                locale: provider.locale,
                localizationsDelegates: const [
                  AppLocalizationDelegate(),
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [Locale('en'), Locale('id')],
              );
            },
          ),
        );
      },
    );
  }
}
