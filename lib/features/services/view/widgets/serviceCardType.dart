import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/material.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/button_custom.dart';

class serviceCardTypeCustom extends StatelessWidget {
  final IconData personIcon;
  final List<Color> gradientColor;
  final String title;
  final void Function() onPressed;
  const serviceCardTypeCustom({
    super.key,
    required this.personIcon,
    required this.gradientColor,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(15),
      width: .infinity,
      height: 230,
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: .center,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: gradientColor,
              ),
            ),
            child: Icon(personIcon, color: Colors.white, size: 40),
          ),
          SizedBox(height: 10),
          Text(
            title,
            style: AppTextStyles.textRegular.copyWith(
              color: AppColors.text,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            context.l10n.serviceDescription,
            style: AppTextStyles.textMedium.copyWith(
              color: AppColors.inputText,
            ),
          ),
          SizedBox(height: 15),
          ButtonCustom(
            title: context.l10n.startNow,
            iconData: Icons.chevron_right,
            onPressed: onPressed,
          ),
        ],
      ),
    );
  }
}
