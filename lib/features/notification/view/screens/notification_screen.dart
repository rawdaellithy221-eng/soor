import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/features/notification/view/widgets/notification_appBar.dart';

import '../../../../core/routes/app_routes.dart';
import '../../data/mock_notification.dart';
import '../widgets/notification_card.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 68,
              child:
              NotificationAppbar(
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go(AppRouter.home);
                  }
                },
                title: context.l10n.notifications,
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                itemCount: mockNotifications.length,
                itemBuilder: (context, index) => NotificationCard(
                  notification: mockNotifications[index],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
