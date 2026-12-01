import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';

class MoreMenuTile extends StatelessWidget {
  const MoreMenuTile({
    super.key,
    required this.title,
    required this.icon,
    this.leadingText,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final String? leadingText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(8),
    child: Container(
      height: 43,
      padding: const EdgeInsets.symmetric(horizontal: 11),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        textDirection: Directionality.of(context),
        children: [
          Icon(icon, color: AppColors.textLight, size: 15),
          const SizedBox(width: 8),
          Text(
            title,
            style: AppTextStyles.textMedium.copyWith(
              color: AppColors.text,
              fontSize: 14,
            ),
          ),
          const Spacer(),
          if (leadingText != null) ...[
            Text(
              leadingText!,
              style: AppTextStyles.textMedium.copyWith(
                color: AppColors.secondaryGold,
                fontSize: 13,
              ),
            ),
            const SizedBox(width: 4),
          ],
          Icon(Icons.chevron_right, color: AppColors.inputText, size: 19),
        ],
      ),
    ),
  );
}
