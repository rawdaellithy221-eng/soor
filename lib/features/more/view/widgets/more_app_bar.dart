import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';

class MoreAppBar extends StatelessWidget {
  const MoreAppBar({super.key, required this.title, this.showBack = false});

  final String title;
  final bool showBack;

  @override
  Widget build(BuildContext context) => Container(
    height: 56,
    width: double.infinity,
    color: AppColors.headerBackground,
    child: Stack(
      alignment: Alignment.center,
      children: [
        Text(
          title,
          style: AppTextStyles.textMedium.copyWith(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (showBack)
          Positioned(
            right: 8,
            child: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(
                Icons.arrow_back,
                color: AppColors.text,
                size: 20,
              ),
            ),
          ),
      ],
    ),
  );
}
