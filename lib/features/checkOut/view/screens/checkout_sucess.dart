import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/styles/app_text_style.dart';
import '../../../../core/widgets/button_custom.dart';

class checkOutSuccessScreen extends StatelessWidget {
  const checkOutSuccessScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 3),
            Image.asset(
              'assets/images/checkOutSuccess.png',
              width: 180,
              height: 180,
              fit: BoxFit.contain,
            ),
            Text(
              context.l10n.bookingSuccess,
              style: AppTextStyles.displayBold.copyWith(
                color: AppColors.text,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.bookingCreatedSuccess,
              style: AppTextStyles.textMedium.copyWith(
                color: AppColors.inputText,
                fontSize: 14,
              ),
            ),
            const Spacer(flex: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: .end,
                spacing: 10,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryGold,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        context.l10n.followOrder,
                        style: AppTextStyles.textMedium.copyWith(
                          color: AppColors.text,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        context.go(AppRouter.home);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.inputBackground,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        context.l10n.goHome,
                        style: AppTextStyles.textMedium.copyWith(
                          color: AppColors.secondaryGold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
