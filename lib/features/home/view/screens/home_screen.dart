import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/routes/app_routes.dart';
import 'package:soor/core/cubit/home/home_cubit.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/widgets/logo_custom.dart';

import '../widgets/circleDataButton.dart';
import '../widgets/current_booking_card.dart';
import '../widgets/customer_review_card.dart';
import '../../../../core/widgets/bottom_nav_bar.dart';
import '../../data/mock_customer_reviews.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    print('Current Locale: ${Localizations.localeOf(context)}');
    print('Current Direction: ${Directionality.of(context)}');
    return BlocProvider(
      create: (_) => HomeCubit(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        bottomNavigationBar: const BottomNavBar(),
        body: SafeArea(
          child: Directionality(
            textDirection: Directionality.of(context),
              child: Column(
                children: [
                  Padding(
                    padding: const .only(right: 20, left: 10, top: 10),
                    child: _AppBarCustom(context),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const .only(
                          top: 10,
                          right: 12,
                          left: 12,
                          bottom: 6,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.discountFirstBooking,
                              style: AppTextStyles.displayBold.copyWith(
                                color: AppColors.text,
                                fontSize: 35,
                              ),
                            ),
                            SizedBox(height: 10),
                            _bookButton(
                              context,
                              onPressed: () {
                                context.push(AppRouter.location);
                              },
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: .start,
                              children: [
                                Text(
                                  context.l10n.services,
                                  style: AppTextStyles.textRegular.copyWith(
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Spacer(),
                                GestureDetector(
                                  onTap: () {
                                    context.push(AppRouter.services);
                                  },
                                  child: Row(
                                    mainAxisAlignment: .start,
                                    children: [
                                      Text(
                                        context.l10n.more,
                                        style: AppTextStyles.textMedium.copyWith(
                                          color: AppColors.primaryGold,
                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_forward_ios_sharp,
                                        color: AppColors.primaryGold,
                                        size: 15,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: .start,
                              children: [
                                GradientCircleButton(
                                  size: 100,
                                  label: context.l10n.serviceRequestPerson,
                                  icon: Icons.person_outline,
                                  onTap: () {
                                    context.push(AppRouter.location);
                                  },
                                  gradientColors: const [
                                    Color(0xFFD97724),
                                    Color(0xFF9C5214),
                                    Color(0xFF4A2508),
                                  ],
                                ),
                                SizedBox(width: 18),
                                GradientCircleButton(
                                  size: 100,
                                  label: context.l10n.serviceEvents,
                                  icon: Icons.group_outlined,
                                  onTap: () {
                                    context.push(AppRouter.location);
                                  },
                                  gradientColors: const [
                                    Color(0xFF0A7E9E),
                                    Color(0xFF055770),
                                    Color(0xFF022F3E),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 15),
                            Text(
                              context.l10n.currentBooking,
                              style: AppTextStyles.textRegular.copyWith(
                                color: AppColors.text,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 10),
                            CurrentBookingCard(
                              bookingNumber: '#12336455',
                              status: context.l10n.homeBookingFinished,
                              price: context.l10n.priceCurrencyBefore('1600'),
                              time: context.l10n.todayBookingTime,
                            ),
                            SizedBox(height: 15),
                            Text(
                              context.l10n.customerReviews,
                              style: AppTextStyles.textRegular.copyWith(
                                color: AppColors.text,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 10),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: mockCustomerReviews.length,
                              itemBuilder: (context, index) {
                                final review = mockCustomerReviews[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: CustomerReviewCard(
                                    customerName: [
                                      context.l10n.customerNameOne,
                                      context.l10n.customerNameTwo,
                                      context.l10n.customerNameThree,
                                    ][index],
                                    rating: review.rating,
                                    reviewText: [
                                      context.l10n.reviewTextOne,
                                      context.l10n.reviewTextTwo,
                                      context.l10n.reviewTextThree,
                                    ][index],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
          )
        ),
      ),
    );
  }

  Widget _AppBarCustom(BuildContext context) {
    return Row(
      mainAxisAlignment: .start,
      children: [
        logoCustom(),
        Spacer(),
        IconButton(
          iconSize: 25,
          onPressed: () => context.push(AppRouter.notifications),
          icon: Icon(Icons.notifications_none),
          color: AppColors.text,
        ),
      ],
    );
  }

  Widget _bookButton(BuildContext context, {void Function()? onPressed}) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.oceanTeal,
        elevation: 0,
        minimumSize: const Size(0, 36),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        textDirection: Directionality.of(context),
        children: [
          Text(
            context.l10n.bookNow,
            style: AppTextStyles.textRegular.copyWith(color: AppColors.text),
          ),
          SizedBox(width: 6),
          Icon(Icons.arrow_back, size: 16, color: AppColors.text),
        ],
      ),
    );
  }
}
