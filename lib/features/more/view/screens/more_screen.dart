import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/cubit/more/more_cubit.dart';
import 'package:soor/core/cubit/language/language_cubit.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/routes/app_routes.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/widgets/bottom_nav_bar.dart';

import '../widgets/more_app_bar.dart';
import '../widgets/more_menu_tile.dart';
import '../widgets/profile_card.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => MoreCubit(),
    child: BlocBuilder<MoreCubit, MoreState>(
      builder: (context, state) => Scaffold(
        backgroundColor: AppColors.background,
        bottomNavigationBar: const BottomNavBar(initialIndex: 3),
        body: SafeArea(
          child: Directionality(
            textDirection: Directionality.of(context),
            child: Column(
              children: [
                MoreAppBar(title: context.l10n.more),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        ProfileCard(
                          name: state.profileName == 'كريم خليل السيد'
                              ? context.l10n.profileName
                              : state.profileName,
                          phone: state.profilePhone,
                          onEdit: () => context.push(
                            AppRouter.account,
                            extra: context.read<MoreCubit>(),
                          ),
                        ),
                        const SizedBox(height: 10),
                        BlocBuilder<LanguageCubit, LanguageState>(
                          builder: (context, languageState) => MoreMenuTile(
                            title: context.l10n.changeLanguage,
                            leadingText:
                                languageState.locale.languageCode == 'ar'
                                ? context.l10n.english
                                : context.l10n.arabic,
                            icon: Icons.language,
                            onTap: () =>
                                context.read<LanguageCubit>().toggleLanguage(),
                          ),
                        ),
                        const SizedBox(height: 7),
                        MoreMenuTile(
                          title: context.l10n.chats,
                          icon: Icons.chat_bubble_outline,
                          onTap: () => context.push(AppRouter.chats),
                        ),
                        const SizedBox(height: 7),
                        MoreMenuTile(
                          title: context.l10n.policy,
                          icon: Icons.description_outlined,
                          onTap: () => context.push(AppRouter.policy),
                        ),
                        const SizedBox(height: 7),
                        MoreMenuTile(
                          title: context.l10n.logout,
                          icon: Icons.logout,
                          onTap: () => context.go(AppRouter.signin),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
