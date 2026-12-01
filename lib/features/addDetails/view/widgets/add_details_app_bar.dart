import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';

class AddDetailsAppBar extends StatelessWidget {
  final String title;
  final void Function()? onPressed;
  const AddDetailsAppBar({super.key, this.onPressed, required this.title});

  @override
  Widget build(BuildContext context) => Container(
    height: 58,
    color: AppColors.headerBackground,
    child: Row(
      mainAxisAlignment: .start,
      children: [
        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: AppColors.inputBackground,
            fixedSize: const Size(44, 44),
            shape: const CircleBorder(),
          ),
          onPressed: onPressed,
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.text,
            size: 20,
          ),
        ),
        SizedBox(width: 120),
        Text(
          title,
          style: AppTextStyles.textMedium.copyWith(color: AppColors.text),
        ),
      ],
    ),
  );
}
