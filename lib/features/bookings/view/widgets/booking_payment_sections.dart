import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/features/bookings/data/booking.dart';
import 'package:soor/core/localization/localization_context.dart';

class AdditionalTimeSection extends StatelessWidget {
  const AdditionalTimeSection({
    super.key,
    required this.booking,
    required this.hours,
  });
  final Booking booking;
  final int hours;

  @override
  Widget build(BuildContext context) => _SectionRow(
    title: context.l10n.additionalTime,
    leading: Text(context.l10n.hoursCount('$hours')),
  );
}

class VisaPaymentSection extends StatelessWidget {
  const VisaPaymentSection({super.key});

  @override
  Widget build(BuildContext context) => _SectionRow(
    title: context.l10n.paymentMethods,
    leading: Text(
      'VISA',
      style: TextStyle(
        color: Color(0xFF168BFF),
        fontWeight: FontWeight.w900,
        fontStyle: FontStyle.italic,
      ),
    ),
  );
}

class PaymentSummarySection extends StatelessWidget {
  const PaymentSummarySection({super.key, required this.booking});
  final Booking booking;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
    decoration: _decoration(),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.paymentSummary,
          style: AppTextStyles.textMedium.copyWith(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 9),
        _amountRow(context, context.l10n.orderValue, booking.orderAmount),
        if (booking.additionalTimeHours != null) ...[
          const SizedBox(height: 6),
          _amountRow(
            context,
            context.l10n.additionalTimeService(
              '${booking.additionalTimeHours}',
            ),
            booking.additionalTimeFee,
          ),
        ],
        const SizedBox(height: 6),
        _amountRow(context, context.l10n.serviceFee, booking.serviceFee),
        const SizedBox(height: 7),
        _amountRow(
          context,
          context.l10n.total,
          booking.totalAmount,
          highlighted: true,
        ),
      ],
    ),
  );

  Widget _amountRow(
    BuildContext context,
    String label,
    int amount, {
    bool highlighted = false,
  }) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        label,
        style: AppTextStyles.textMedium.copyWith(
          color: highlighted ? AppColors.secondaryGold : AppColors.inputText,
          fontSize: 12,
          fontWeight: highlighted ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      Text(
        context.l10n.priceRiyal('$amount'),
        style: AppTextStyles.textMedium.copyWith(
          color: highlighted ? AppColors.secondaryGold : AppColors.textLight,
          fontSize: 12,
          fontWeight: highlighted ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    ],
  );
}

class _SectionRow extends StatelessWidget {
  const _SectionRow({required this.title, required this.leading});
  final String title;
  final Widget leading;

  @override
  Widget build(BuildContext context) => Container(
    height: 44,
    padding: const EdgeInsets.symmetric(horizontal: 11),
    decoration: _decoration(),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text(
        title,
        style: AppTextStyles.textMedium.copyWith(
          color: AppColors.text,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
        DefaultTextStyle(
          style: AppTextStyles.textMedium.copyWith(
            color: AppColors.text,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          child: leading,
        ),

      ],
    ),
  );
}

BoxDecoration _decoration() => BoxDecoration(
  color: AppColors.background,
  border: Border.all(color: AppColors.border),
  borderRadius: BorderRadius.circular(11),
);
