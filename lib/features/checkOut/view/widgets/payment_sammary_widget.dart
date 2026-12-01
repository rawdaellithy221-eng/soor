import 'package:flutter/material.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/styles/app_text_style.dart';
import '../../../../core/localization/localization_context.dart';

class PaymentSummaryCard extends StatelessWidget {
  final String orderAmount;
  final String serviceFee;
  final String totalAmount;

  const PaymentSummaryCard({
    super.key,
    required this.orderAmount,
    required this.serviceFee,
    required this.totalAmount,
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
            Text(
              context.l10n.paymentSummary,
              style: AppTextStyles.textRegular.copyWith(
                color: AppColors.text,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            _row(
              context.l10n.orderValue,
              orderAmount,
              color: AppColors.inputText,
            ),
            const SizedBox(height: 12),
            _row(
              context.l10n.serviceFee,
              serviceFee,
              color: AppColors.inputText,
            ),
            const SizedBox(height: 14),
            _row(
              context.l10n.total,
              totalAmount,
              color: AppColors.secondaryGold,
              isBold: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(
    String label,
    String value, {
    required Color color,
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.textMedium.copyWith(
            color: color,
            fontSize: 15,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.textMedium.copyWith(
            color: color,
            fontSize: 15,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
