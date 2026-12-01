import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/features/bookings/data/booking.dart';

import 'booking_status_label.dart';

class BookingCard extends StatelessWidget {
  const BookingCard({super.key, required this.booking, this.onTap});

  final Booking booking;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(11),
    child: Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        mainAxisAlignment: .start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                booking.id,
                style: AppTextStyles.textMedium.copyWith(
                  color: AppColors.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.priceRiyal(booking.price.split(' ').first),
                style: AppTextStyles.textMedium.copyWith(
                  color: AppColors.secondaryGold,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                BookingStatusLabel(
                  label: booking.status,
                  color: booking.statusColor,
                ),
                const SizedBox(height: 6),
                Text(
                  context.bookingTime(booking.time),
                  textDirection: Directionality.of(context),
                  style: AppTextStyles.textMedium.copyWith(
                    color: AppColors.inputText,
                    fontSize: 11,
                  ),
                ),
                if (booking.canRate) ...[
                  const SizedBox(height: 3),
                  InkWell(
                    onTap: () {},
                    child: Row(
                      mainAxisAlignment: .start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          context.l10n.ratingAdd,
                          style: AppTextStyles.textMedium.copyWith(
                            color: AppColors.oceanTeal,
                            fontSize: 15,
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                          size: 20,
                          color: AppColors.oceanTeal,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
