import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/routes/app_routes.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/bottom_nav_bar.dart';
import '../widgets/serviceCardType.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const BottomNavBar(initialIndex: 1),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            _appBarCustom(context),
            Padding(
              padding: .all(15),
              child: Column(
                children: [
                  serviceCardTypeCustom(
                    personIcon: Icons.person_outline,
                    title: context.l10n.serviceRequestPerson,
                    gradientColor: const [
                      Color(0xFFD97724),
                      Color(0xFF9C5214),
                      Color(0xFF4A2508),
                    ],
                    onPressed: () {
                      context.push(AppRouter.location);
                    },
                  ),
                  SizedBox(height: 20),
                  serviceCardTypeCustom(
                    personIcon: Icons.group_outlined,
                    title: context.l10n.serviceEvents,
                    gradientColor: const [
                      Color(0xFF0A7E9E),
                      Color(0xFF055770),
                      Color(0xFF022F3E),
                    ],
                    onPressed: () {
                      context.push(AppRouter.location);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _appBarCustom(BuildContext context) {
    return Container(
      padding: .only(top: 10),
      height: 50,
      width: .infinity,
      decoration: BoxDecoration(color: AppColors.inputBackground),
      child: Center(
        child: Text(
          context.l10n.services,
          style: AppTextStyles.textRegular.copyWith(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
