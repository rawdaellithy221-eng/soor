import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/features/bookings/data/booking.dart';
import 'package:soor/core/localization/localization_context.dart';

class OrderTrackingSection extends StatelessWidget {
  const OrderTrackingSection({super.key, required this.booking});
  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final currentStep = switch (booking.status) {
      'قبول الحجز' => 0,
      'وصول الحارس' => 1,
      _ => 2,
    };
    final titles = [
      context.l10n.guardAccepted,
      context.l10n.guardArrived,
      context.l10n.orderComplete,
    ];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(11, 10, 11, 12),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.orderTracking,
            style: AppTextStyles.textMedium.copyWith(
              color: AppColors.text,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          ...List.generate(titles.length, (index) {
            final done = index < currentStep;
            final active = index == currentStep;
            final color = done
                ? AppColors.oceanTeal
                : active
                ? AppColors.oceanTeal
                : AppColors.border;
            return SizedBox(
              height: 47,
              child: Row(
                mainAxisAlignment: .start,
                children: [
                  SizedBox(
                    width: 23,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        if (index < titles.length - 1)
                          Positioned(
                            top: 22,
                            bottom: 0,
                            child: Container(width: 2, color: color),
                          ),
                        Container(
                          width: active ? 22 : 19,
                          height: active ? 22 : 19,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: active
                                ? AppColors.oceanTeal
                                : done
                                ? AppColors.oceanTeal
                                : const Color(0xFF073C4B),
                            border: active
                                ? Border.all(
                              color: const Color(0xFF52C9EA),
                              width: 2,
                            )
                                : null,
                          ),
                          child: Icon(
                            done ? Icons.check : Icons.circle,
                            color: Colors.white,
                            size: done ? 13 : 7,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          titles[index],
                          style: AppTextStyles.textMedium.copyWith(
                            color: index <= currentStep
                                ? AppColors.oceanTeal
                                : AppColors.inputText,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          context.l10n.trackingDescription,
                          style: AppTextStyles.textMedium.copyWith(
                            color: AppColors.inputText,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
