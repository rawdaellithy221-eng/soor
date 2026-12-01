import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';

class ButtonCustom extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final IconData? iconData;

  const ButtonCustom({
    super.key,
    this.iconData,
    required this.title,
    required this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryGold,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: AppTextStyles.textMedium.copyWith(color: AppColors.text),
            ),
            const SizedBox(width: 8),
            Icon(iconData, size: 20, color: AppColors.text),


          ],
        ),
      ),
    );
  }
}
