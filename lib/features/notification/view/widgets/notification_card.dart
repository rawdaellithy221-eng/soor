import 'package:flutter/material.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';

import '../../data/notification.dart' as model;

class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key, required this.notification});

  final model.Notification notification;

  @override
  Widget build(BuildContext context) {
    final time = '${notification.createdAt.hour.toString().padLeft(2, '0')}.${notification.createdAt.minute.toString().padLeft(2, '0')}';
    final title = notification.title == 'requestAccepted'
        ? context.l10n.requestAcceptedNotification
        : notification.title;
    final message = notification.message == 'guardOnTheWay'
        ? context.l10n.guardOnTheWay
        : notification.message;

    return Card(
      color: AppColors.inputBackground,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
        child: Row(
          mainAxisAlignment: .start,
          children: [
            Image.asset('assets/images/notificationLogo.png', width: 34, height: 34),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(title,
                      textAlign: TextAlign.end,
                      style: AppTextStyles.textRegular.copyWith(
                        color: AppColors.text,
                        fontWeight: FontWeight.w500
                      )),
                  const SizedBox(height: 4),
                  Text(message,
                      textAlign: TextAlign.end,
                      style: AppTextStyles.textRegular.copyWith(
                        color: AppColors.textLight,
                        fontSize: 12,
                      )),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(time,
                style: AppTextStyles.textRegular.copyWith(
                  color: AppColors.inputText,
                  fontSize: 11,
                )),
          ],
        ),
      ),
    );
  }
}
