import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';

class ChatCard extends StatelessWidget {
  const ChatCard({
    super.key,
    required this.time,
    required this.unreadCount,
    required this.isRead,
  });

  final String time;
  final int unreadCount;
  final bool isRead;

  @override
  Widget build(BuildContext context) => Container(
    height: 62,
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.symmetric(horizontal: 9),
    decoration: BoxDecoration(
      color: AppColors.inputBackground,
      borderRadius: BorderRadius.circular(9),
    ),
    child: Row(
      children: [
        Image.asset('assets/images/chatLogo.png', width: 30, height: 25),
        SizedBox(width: 7),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              textDirection: .ltr,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (unreadCount > 0) ...[
                  Container(
                    width: 16,
                    height: 16,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$unreadCount',
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                  const SizedBox(width: 5),
                ],
                Text(
                  'Soor',
                  style: AppTextStyles.textMedium.copyWith(
                    color: AppColors.secondaryGold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            Text(
              context.l10n.serviceExcellent,
              style: AppTextStyles.textMedium.copyWith(
                color: AppColors.text,
                fontSize: 14,
              ),
            ),
          ],
        ),
        Spacer(),
        Icon(
          isRead ? Icons.done_all : Icons.done,
          color: AppColors.secondaryGold,
          size: 15,
        ),
        const SizedBox(width: 8),
        Text(
          time,
          style: AppTextStyles.textMedium.copyWith(
            color: AppColors.inputText,
            fontSize: 11,
          ),
        ),
      ],
    ),
  );
}
