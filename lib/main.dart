import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soor/core/routes/app_routes.dart';
import 'package:soor/core/cubit/language/language_cubit.dart';
import 'package:soor/core/localization/generated/app_localizations.dart';

import 'core/theme/colors/app_colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final languageCubit = LanguageCubit();
  await languageCubit.loadLanguage();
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
