import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';

class BookingDetailsAppBar extends StatelessWidget {
  const BookingDetailsAppBar({super.key, required this.bookingId});

  final String bookingId;

  @override
  Widget build(BuildContext context) => Container(
    height: 60,
    color: AppColors.headerBackground,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: Row(
      mainAxisAlignment: .start,
      children: [
        _CircleButton(
          icon: Icons.arrow_back,
          color: AppColors.inputBackground,
          onTap: () => context.pop(),
        ),
        Expanded(
          child: Center(
            child: Text(
              bookingId,
              style: AppTextStyles.textMedium.copyWith(
                color: AppColors.text,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        _CircleButton(
          icon: Icons.chat_bubble,
          color: AppColors.oceanTeal,
          onTap: () {},
        ),
      ],
    ),
  );
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    customBorder: const CircleBorder(),
    child: Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Icon(icon, color: AppColors.text, size: 19),
    ),
  );
}
