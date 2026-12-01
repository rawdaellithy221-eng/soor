import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/routes/app_routes.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key, this.initialIndex = 0, this.onTap});

  final int initialIndex;
  final ValueChanged<int>? onTap;

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _handleTap(int index) {
    setState(() => _currentIndex = index);
    widget.onTap?.call(index);
    if (index == 0) {
      context.go(AppRouter.home);
    } else if (index == 1) {
      context.go(AppRouter.services);
    } else if (index == 2) {
      context.go(AppRouter.bookings);
    } else if (index == 3) {
      context.go(AppRouter.more);
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = <_NavItem>[
      _NavItem(
        label: context.l10n.home,
        icon: Icons.home_outlined,
        activeIcon: Icons.home,
      ),
      _NavItem(
        label: context.l10n.services,
        icon: Icons.flash_on_rounded,
        activeIcon: Icons.flash_on_rounded,
      ),
      _NavItem(
        label: context.l10n.bookings,
        icon: Icons.event_outlined,
        activeIcon: Icons.event,
      ),
      _NavItem(
        label: context.l10n.more,
        icon: Icons.more_horiz,
        activeIcon: Icons.more_horiz,
      ),
    ];

    return Directionality(
      textDirection: Directionality.of(context),
      child: Container(
        height: 68,
        decoration: const BoxDecoration(
          color: AppColors.headerBackground,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: Row(
          children: List.generate(items.length, (index) {
            final item = items[index];
            final selected = index == _currentIndex;
            final color = selected ? AppColors.secondaryGold : AppColors.text;
            return Expanded(
              child: InkWell(
                onTap: () => _handleTap(index),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      selected ? item.activeIcon : item.icon,
                      size: 24,
                      color: color,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.label,
                      style: AppTextStyles.textMedium.copyWith(
                        color: color,
                        fontSize: 11,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}
