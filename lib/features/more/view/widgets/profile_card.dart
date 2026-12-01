import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.name,
    required this.phone,
    required this.onEdit,
  });

  final String name;
  final String phone;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    decoration: BoxDecoration(
      color: const Color(0xFF00394C),
      borderRadius: BorderRadius.circular(9),
    ),
    child: Row(
        textDirection: Directionality.of(context),
      mainAxisAlignment: .start,
      children: [
        const CircleAvatar(
          radius: 15,
          backgroundColor: Color(0xFF38788A),
          child: Icon(
            Icons.person_outline,
            color: AppColors.textLight,
            size: 18,
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: AppTextStyles.textMedium.copyWith(
                color: AppColors.text,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              phone,
              style: AppTextStyles.textMedium.copyWith(
                color: AppColors.inputText,
                fontSize: 10,
              ),
            ),
          ],
        ),
        Spacer(),
        IconButton(
          onPressed: onEdit,
          icon: const Icon(Icons.edit, color: AppColors.text, size: 18),
        ),
      ],
    ),
  );
}
