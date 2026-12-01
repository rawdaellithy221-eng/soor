import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/styles/app_text_style.dart';

class CustomPinField extends StatelessWidget {
  final PinInputController? pinController;
  final ValueChanged<String> onChanged;
  final ValueChanged<String>? onCompleted;

  const CustomPinField({
    super.key,
    this.pinController,
    required this.onChanged,
    this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialPinField(
      length: 6,
      pinController: pinController,
      keyboardType: TextInputType.number,
      autoFocus: true,
      theme: MaterialPinTheme(
        shape: MaterialPinShape.outlined,
        cellSize: const Size(46, 46),
        spacing: 8,
        borderRadius: BorderRadius.circular(8),
        fillColor: AppColors.inputBackground,
        focusedFillColor: AppColors.inputBackground,
        filledFillColor: AppColors.inputBackground,
        borderColor: AppColors.border,
        focusedBorderColor: AppColors.secondaryGold,
        textStyle: AppTextStyles.displayBold.copyWith(
          color: AppColors.text,
          fontSize: 22,
        ),
        cursorColor: AppColors.text,
        entryAnimation: MaterialPinAnimation.none,
      ),
      onChanged: onChanged,
      onCompleted: onCompleted,
    );
  }
}
