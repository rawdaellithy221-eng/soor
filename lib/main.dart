import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:soor/core/routes/app_routes.dart';
import 'package:soor/core/cubit/language/language_cubit.dart';
import 'package:soor/core/localization/generated/app_localizations.dart';
import 'package:soor/core/services/local_notifications_service.dart';

import 'core/services/firebase_push_notification_services.dart';
import 'core/theme/colors/app_colors.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final languageCubit = LanguageCubit();
  await languageCubit.loadLanguage();

  await Future.wait([
    PushNotificationsService.init(),
    LocalNotificationService.init(),
  ]);

  OneSignal.initialize("ca5de9d8-9ae9-4c37-bfcb-8b05e8eeccf3");

  OneSignal.Notifications.addClickListener((event) {
    print('Notification clicked');
  });

  await OneSignal.Notifications.requestPermission(false);

  runApp(BlocProvider.value(value: languageCubit, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) => MaterialApp.router(
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: AppColors.background,
          canvasColor: AppColors.background,
        ),
        debugShowCheckedModeBanner: false,
        title: 'Soor',
        locale: state.locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
