import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';

class MainBottomNavBar extends StatelessWidget {
  const MainBottomNavBar({
    super.key,
    required this.controller,
    required this.onItemSelected,
  });

  final TabController controller;
  final ValueChanged<int> onItemSelected;

  static const _items = <_NavItem>[
    _NavItem(
      labelKey: 'main.nav_home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
    ),
    _NavItem(
      labelKey: 'main.nav_my_courses',
      icon: Icons.auto_stories_outlined,
      selectedIcon: Icons.auto_stories,
    ),
    _NavItem(
      labelKey: 'main.nav_study_space',
      icon: Icons.folder_copy_outlined,
      selectedIcon: Icons.folder_copy,
    ),
    _NavItem(
      labelKey: 'main.nav_downloads',
      icon: Icons.download_outlined,
      selectedIcon: Icons.download,
    ),
    _NavItem(
      labelKey: 'main.nav_qr',
      icon: Icons.qr_code_scanner,
      selectedIcon: Icons.qr_code_scanner,
    ),
    _NavItem(
      labelKey: 'main.nav_profile',
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final colors = AppColors.of(context);
        final selectedIndex = controller.index;
        return Container(
          decoration: BoxDecoration(
            color: colors.surfaceContainer,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            border: Border(top: BorderSide(color: colors.goldBorder30)),
            boxShadow: [
              BoxShadow(
                color: colors.brandGold.withValues(alpha: 0.1),
                offset: const Offset(0, -4),
                blurRadius: 20,
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Row(
                children: [
                  for (var i = 0; i < _items.length; i++)
                    Expanded(
                      child: _buildTabItem(
                        context: context,
                        colors: colors,
                        item: _items[i],
                        selected: i == selectedIndex,
                        onTap: () => onItemSelected(i),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabItem({
    required BuildContext context,
    required AppColors colors,
    required _NavItem item,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final color = selected
        ? colors.onPrimaryContainer
        : colors.onSurfaceVariant;
    final duration = AppMotion.duration(context, AppMotion.standard);

    return AppPressable(
      pressedScale: 0.97,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: AnimatedContainer(
            duration: duration,
            curve: AppMotion.enterCurve,
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 3),
            decoration: BoxDecoration(
              color: selected ? colors.primaryContainer : Colors.transparent,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedScale(
                  scale: selected ? 1.06 : 1,
                  duration: duration,
                  curve: AppMotion.enterCurve,
                  child: AnimatedSwitcher(
                    duration: duration,
                    switchInCurve: AppMotion.enterCurve,
                    switchOutCurve: AppMotion.exitCurve,
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(
                        scale: Tween<double>(
                          begin: 0.92,
                          end: 1,
                        ).animate(animation),
                        child: child,
                      ),
                    ),
                    child: Icon(
                      selected ? item.selectedIcon : item.icon,
                      key: ValueKey(selected),
                      size: 22,
                      color: color,
                    ),
                  ),
                ),
                const SizedBox(height: 1),
                AnimatedDefaultTextStyle(
                  duration: duration,
                  curve: AppMotion.enterCurve,
                  style:
                      Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: color,
                        fontSize: 9,
                        height: 1.15,
                      ) ??
                      const TextStyle(),
                  child: Text(
                    item.labelKey.tr(),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.labelKey,
    required this.icon,
    required this.selectedIcon,
  });

  final String labelKey;
  final IconData icon;
  final IconData selectedIcon;
}
