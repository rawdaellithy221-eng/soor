import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/styles/app_text_style.dart';
import '../../../../core/widgets/button_custom.dart';

class PasswordChangedScreen extends StatelessWidget {
  const PasswordChangedScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 3),
            Image.asset(
              'assets/images/Illustration Success.png',
              width: 180,
              height: 180,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 24),
            Text(
              context.l10n.bookingSuccess,
              style: AppTextStyles.displayBold.copyWith(
                color: AppColors.text,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.accountCreatedSuccess,
              style: AppTextStyles.textMedium.copyWith(
                color: AppColors.inputText,
                fontSize: 14,
              ),
            ),
            const Spacer(flex: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ButtonCustom(
                title: context.l10n.login,
                onPressed: () {
                  context.go(AppRouter.signin);
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
