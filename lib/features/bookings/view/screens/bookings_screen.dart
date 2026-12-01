import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/routes/app_routes.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/widgets/bottom_nav_bar.dart';
import 'package:soor/features/bookings/data/mock_bookings.dart';
import 'package:soor/features/bookings/view/widgets/booking_card.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    bottomNavigationBar: const BottomNavBar(initialIndex: 2),
    body: SafeArea(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Container(
            height: 61,
            width: double.infinity,
            alignment: Alignment.center,
            color: AppColors.headerBackground,
            child: Text(
              context.l10n.bookings,
              style: AppTextStyles.textMedium.copyWith(
                color: AppColors.text,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(10, 14, 10, 10),
              itemCount: mockBookings.length,
              itemBuilder: (context, index) => BookingCard(
                booking: mockBookings[index],
                onTap: () => context.push(
                  AppRouter.bookingDetails,
                  extra: mockBookings[index],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
