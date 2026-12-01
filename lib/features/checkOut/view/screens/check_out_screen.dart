import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/routes/app_routes.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/features/addDetails/view/widgets/add_details_app_bar.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/widgets/button_custom.dart';
import '../../../location/view/widgets/location_card.dart';
import '../widgets/booking_details_card.dart';
import '../widgets/payment_method_widget.dart';
import '../widgets/payment_sammary_widget.dart';

class CheckOut extends StatelessWidget {
  const CheckOut({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            AddDetailsAppBar(
              title: context.l10n.reviewDetails,
              onPressed: () {
                if (context.canPop()) {
                  context.pop;
                } else {
                  context.go(AppRouter.addDetails);
                }
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: .all(17),
                      child: Column(
                        crossAxisAlignment: .end,
                        children: [
                          LocationCard(),
                          SizedBox(height: 20),
                          BookingCard(
                            price: context.l10n.priceRiyal('1550'),
                            dateTime: '260/10/2022  3:00 pm',
                            guards: context.l10n.guardsCountValue('3'),
                          ),
                          SizedBox(height: 20),
                          PaymentMethodsSection(),
                          SizedBox(height: 20),
                          PaymentSummaryCard(
                            orderAmount: context.l10n.priceRiyal('1500'),
                            serviceFee: context.l10n.priceRiyal('50'),
                            totalAmount: context.l10n.priceRiyal('1550'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ButtonCustom(
              title: context.l10n.payment,
              onPressed: () {
                context.go(AppRouter.checkOutSuccess);
              },
            ),
          ],
        ),
      ),
    );
  }
}
