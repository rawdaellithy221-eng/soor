import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../widgets/more_app_bar.dart';

class PolicyScreen extends StatelessWidget {
  const PolicyScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: SafeArea(
      child: Directionality(
        textDirection: Directionality.of(context),
        child: Column(
          children: [
            MoreAppBar(title: context.l10n.policy, showBack: true),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(14),
                child: Text(
                  '${context.l10n.termsIntroductionTitle}\n${context.l10n.termsIntroduction}\n\n${context.l10n.termsDefinitionsTitle}\n${context.l10n.termsDefinitions}\n\n${context.l10n.termsUsageTitle}\n${context.l10n.termsUsage}\n\n${context.l10n.termsServicesTitle}',
                  textAlign: TextAlign.right,
                  style: AppTextStyles.textRegular.copyWith(
                    color: AppColors.textLight,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
