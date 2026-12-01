import 'package:flutter/material.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';

class BookingStatusLabel extends StatelessWidget {
  const BookingStatusLabel({
    super.key,
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      context.bookingStatus(label),
      style: AppTextStyles.textMedium.copyWith(
        color: Colors.white,
        fontSize: 12,
        height: 1.4,
      ),
    ),
  );
}
