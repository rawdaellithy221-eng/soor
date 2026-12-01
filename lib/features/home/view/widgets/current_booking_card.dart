import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../bookings/data/mock_bookings.dart';

class CurrentBookingCard extends StatelessWidget {
  final String? bookingNumber;
  final String? status;
  final String? price;
  final String? time;
  final VoidCallback? onAddRating;
  const CurrentBookingCard({
    super.key,
    this.bookingNumber,
    this.status,
    this.price,
    this.time,
    this.onAddRating,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: .start,
            children: [
              Text(
                bookingNumber!,
                style: AppTextStyles.textMedium.copyWith(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF039855),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status!,
                  style: AppTextStyles.textMedium.copyWith(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: .start,
            children: [
              Text(
                price!,
                style: AppTextStyles.displayBold.copyWith(
                  color: AppColors.secondaryGold,
                  fontSize: 20,
                ),
              ),
              Spacer(),
              Text(
                time!,
                style: AppTextStyles.textMedium.copyWith(
                  color: AppColors.inputText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: onAddRating,
            child: GestureDetector(
              onTap: () => context.push(
                AppRouter.bookingDetails,
                extra: mockBookings[2],
              ),
              child: Row(
                mainAxisAlignment: .start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    context.l10n.ratingAdd,
                    style: AppTextStyles.textMedium.copyWith(
                      color: AppColors.oceanTeal,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios_sharp,
                    size: 12,
                    color: AppColors.oceanTeal,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
