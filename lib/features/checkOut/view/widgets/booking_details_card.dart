import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';

import '../../../../core/theme/styles/app_text_style.dart';
import '../../../../core/localization/localization_context.dart';

class BookingCard extends StatelessWidget {
  final String price;
  final String dateTime;
  final String guards;
  final VoidCallback? onShowMore;

  const BookingCard({
    super.key,
    required this.price,
    required this.dateTime,
    required this.guards,
    this.onShowMore,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Directionality.of(context),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.headerBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.l10n.bookingDetails,
                  style: AppTextStyles.textRegular.copyWith(
                    color: AppColors.inputText,
                    fontSize: 16,
                  ),
                ),
                Text(
                  price,
                  style: AppTextStyles.textMedium.copyWith(
                    color: AppColors.secondaryGold,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.bookingStartTime,
                        style: AppTextStyles.textRegular.copyWith(
                          color: AppColors.inputText,
                          fontSize: 13,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        dateTime,
                        style: AppTextStyles.textRegular.copyWith(
                          color: AppColors.text,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.guardCount,
                        style: AppTextStyles.textRegular.copyWith(
                          color: AppColors.inputText,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        guards,
                        style: AppTextStyles.textRegular.copyWith(
                          color: AppColors.text,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: onShowMore,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    context.l10n.showMore,
                    style: AppTextStyles.textMedium.copyWith(
                      color: AppColors.text,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.keyboard_arrow_down, color: AppColors.text),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
