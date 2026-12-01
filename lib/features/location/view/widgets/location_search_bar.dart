import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../../../../core/theme/styles/app_text_style.dart';

class LocationSearchBar extends StatelessWidget {
  final void Function()? onPressed;
  const LocationSearchBar({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: const BoxDecoration(
            color: AppColors.inputText,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: onPressed,
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF202020),
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextField(
              textAlign: TextAlign.start,
              style: TextStyle(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                hintText: context.l10n.locationSearch,
                hintStyle: AppTextStyles.textMedium.copyWith(
                  color: AppColors.inputText,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: AppColors.inputText,
                  size: 20,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
