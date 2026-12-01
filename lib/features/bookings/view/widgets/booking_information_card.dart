import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/features/bookings/data/booking.dart';
import 'package:soor/core/localization/localization_context.dart';

import 'booking_status_label.dart';

class BookingInformationCard extends StatefulWidget {
  const BookingInformationCard({super.key, required this.booking});

  final Booking booking;

  @override
  State<BookingInformationCard> createState() => _BookingInformationCardState();
}

class _BookingInformationCardState extends State<BookingInformationCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final booking = widget.booking;
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(context.l10n.bookingDetails, style: _mutedStyle()),
              Text(
                context.l10n.priceRiyal('${booking.totalAmount}'),
                style: AppTextStyles.textMedium.copyWith(
                  color: AppColors.secondaryGold,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _detailLine(
            context.l10n.bookingStartTime,
            context.bookingTime(booking.time),
          ),
          const SizedBox(height: 7),
          _detailLine(
            context.l10n.guardCount,
            context.l10n.guardsCountValue('${booking.guardCount}'),
          ),
          if (_expanded) ...[
            const SizedBox(height: 8),
            _detailLine(context.l10n.bookingNumber, booking.id),
          ],
          const SizedBox(height: 9),
          Row(
            mainAxisAlignment: .start,
            children: [
              InkWell(
                onTap: () => setState(() => _expanded = !_expanded),
                child: Row(
                  children: [
                    Icon(
                      _expanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: AppColors.text,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _expanded ? context.l10n.showLess : context.l10n.showMore,
                      style: AppTextStyles.textMedium.copyWith(
                        color: AppColors.text,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              BookingStatusLabel(
                label: booking.status,
                color: booking.statusColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
    decoration: BoxDecoration(
      color: AppColors.background,
      border: Border.all(color: AppColors.border),
      borderRadius: BorderRadius.circular(11),
    ),
    child: child,
  );
}

Widget _detailLine(String label, String value) => Row(
  children: [
    Expanded(
      child: Text(label, textAlign: TextAlign.right, style: _mutedStyle()),
    ),
    const SizedBox(width: 8),
    Expanded(
      child: Text(value, textAlign: TextAlign.right, style: _valueStyle()),
    ),
  ],
);

TextStyle _mutedStyle() =>
    AppTextStyles.textMedium.copyWith(color: AppColors.inputText, fontSize: 12);
TextStyle _valueStyle() =>
    AppTextStyles.textMedium.copyWith(color: AppColors.text, fontSize: 12);
