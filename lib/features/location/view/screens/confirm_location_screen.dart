import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/button_custom.dart';
import '../widgets/location_card.dart';
import '../widgets/appbar_custom.dart';
import '../widgets/custom_textField.dart';

class ConfirmLocationScreen extends StatelessWidget {
  const ConfirmLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            ConfirmLocationAppBar(
              title: context.l10n.confirmLocation,
              onBackPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(AppRouter.location);
                }
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Padding(
                      padding: .all(17),
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          LocationCard(),
                          SizedBox(height: 20),
                          Text(
                            context.l10n.additionalLocationData,
                            style: AppTextStyles.textRegular.copyWith(
                              color: AppColors.text,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          CustomTextField(hint: context.l10n.areaName),
                          SizedBox(height: 10),
                          CustomTextField(hint: context.l10n.houseNumber),
                          SizedBox(height: 10),
                          CustomTextField(hint: context.l10n.floorNumber),
                          SizedBox(height: 10),
                          CustomTextField(hint: context.l10n.addressDetails),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ButtonCustom(
              title: context.l10n.confirm,
              onPressed: () {
                context.push(AppRouter.addDetails);
              },
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
