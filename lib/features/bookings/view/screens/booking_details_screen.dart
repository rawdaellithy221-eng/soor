import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soor/core/cubit/booking/booking_cubit.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/widgets/button_custom.dart';
import 'package:soor/features/bookings/data/booking.dart';
import 'package:soor/features/bookings/view/widgets/booking_details_app_bar.dart';
import 'package:soor/features/bookings/view/widgets/booking_information_card.dart';
import 'package:soor/features/bookings/view/widgets/booking_payment_sections.dart';
import 'package:soor/features/bookings/view/widgets/booking_rating_sheet.dart';
import 'package:soor/features/bookings/view/widgets/order_tracking_section.dart';

class BookingDetailsScreen extends StatelessWidget {
  const BookingDetailsScreen({super.key, required this.booking});
  final Booking booking;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => BookingCubit(bookingKey: '${booking.id}_${booking.status}'),
    child: BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) => Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              BookingDetailsAppBar(bookingId: booking.id),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                  children: [
                    BookingInformationCard(booking: booking),
                    if (state.isAdditionalTime &&
                        booking.status != 'منتهي') ...[
                      const SizedBox(height: 12),
                      AdditionalTimeSection(
                        booking: booking,
                        hours: state.additionalTimeHours,
                      ),
                    ],
                    const SizedBox(height: 12),
                    const VisaPaymentSection(),
                    const SizedBox(height: 12),
                    PaymentSummarySection(booking: booking),
                    const SizedBox(height: 12),
                    OrderTrackingSection(booking: booking),
                  ],
                ),
              ),
              _BookingActions(
                booking: booking,
                isRated: state.isRated,
                ratings: state.ratings,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _BookingActions extends StatelessWidget {
  const _BookingActions({
    required this.booking,
    required this.isRated,
    required this.ratings,
  });
  final Booking booking;
  final bool isRated;
  final List<int> ratings;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
    child: Row(
      children: [
        if (booking.status == 'وصول الحارس' ||
            booking.status == 'قبول الحجز') ...[
          Expanded(
            child: SizedBox(
              height: 42,
              child: ElevatedButton(
                onPressed: (booking.status == 'وصول الحارس')
                    ? () async {
                  final hours = await openAddTimeSheet(context);
                  if (hours != null && context.mounted) {
                    context.read<BookingCubit>().setAdditionalTime(hours);
                  }
                }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primaryGold,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  context.l10n.additionalTime,
                  style: AppTextStyles.textMedium.copyWith(
                    color: AppColors.primaryGold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
        const SizedBox(width: 10),
        Expanded(
          child: SizedBox(
            height: 42,
            child: ElevatedButton(
              onPressed: booking.canRate
                  ? () => openRatingSheet(context, ratings)
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGold,
                disabledBackgroundColor: const Color(0xFF332609),
                foregroundColor: AppColors.text,
                disabledForegroundColor: AppColors.inputText,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                isRated ? context.l10n.rated : context.l10n.rating,
                style: AppTextStyles.textMedium.copyWith(fontSize: 12),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Future<void> openRatingSheet(BuildContext context, List<int> ratings) {
  final bookingCubit = context.read<BookingCubit>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: const Color(0xFF0A0A0A),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
    ),
    builder: (_) => BookingRatingSheet(
      initialRatings: ratings,
      onSubmit: bookingCubit.submitRatings,
    ),
  );
}

Future<int?> openAddTimeSheet(BuildContext context) {
  int hours = 3;

  return showModalBottomSheet<int>(
    context: context,
    backgroundColor: const Color(0xFF121212),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => StatefulBuilder(
      builder: (context, setModalState) => Directionality(
        textDirection: Directionality.of(context),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.l10n.extendTimeSheetTitle,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                context.l10n.serviceDurationHours,
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => setModalState(() => hours++),
                      icon: const Icon(Icons.add, color: Colors.white),
                    ),
                    Text(
                      '$hours',
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    IconButton(
                      onPressed: hours > 1
                          ? () => setModalState(() => hours--)
                          : null,
                      icon: const Icon(Icons.remove, color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ButtonCustom(
                title: context.l10n.confirm,
                onPressed: () {
                  Navigator.pop(context, hours);
                },
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
