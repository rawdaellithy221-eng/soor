import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../widgets/chat_card.dart';
import '../widgets/more_app_bar.dart';

class AllChatsScreen extends StatelessWidget {
  const AllChatsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: SafeArea(
      child: Directionality(
        textDirection: Directionality.of(context),
        child: Column(
          children: [
            MoreAppBar(title: context.l10n.chats, showBack: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(10, 12, 10, 8),
                children: [
                  ChatCard(
                    time: context.l10n.chatTimestampOne,
                    unreadCount: 3,
                    isRead: true,
                  ),
                  ChatCard(
                    time: context.l10n.chatTimestampTwo,
                    unreadCount: 0,
                    isRead: false,
                  ),
                  ChatCard(
                    time: context.l10n.chatTimestampThree,
                    unreadCount: 0,
                    isRead: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
