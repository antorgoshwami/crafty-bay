import 'package:crafty_bay/core/app_strings.dart';
import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:flutter/material.dart';

/// Floating pill four-tab bottom navigation: Home, Categories, Cart, Wish.
///
/// Stateless — the parent owns [currentIndex] and reacts to [onTap].
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.cartCount = 0,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  /// Number shown on the Cart tab; the badge is hidden when 0.
  final int cartCount;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    final items = [
      (icon: Icons.home_rounded, label: AppStrings.home, badge: 0),
      (icon: Icons.grid_view_rounded, label: AppStrings.categories, badge: 0),
      (icon: Icons.shopping_bag_rounded, label: AppStrings.cart, badge: cartCount),
      (icon: Icons.favorite_rounded, label: AppStrings.wish, badge: 0),
    ];

    return Container(
      color: c.background,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 14, 10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: c.navBackground,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: c.border),
              boxShadow: [
                BoxShadow(
                  color: c.shadow,
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (var i = 0; i < items.length; i++)
                  _NavPillItem(
                    icon: items[i].icon,
                    label: items[i].label,
                    badge: items[i].badge,
                    selected: i == currentIndex,
                    onTap: () => onTap(i),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavPillItem extends StatelessWidget {
  const _NavPillItem({
    required this.icon,
    required this.label,
    required this.badge,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final int badge;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: selected ? 14 : 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: selected ? c.primarySoft : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Badge(
              isLabelVisible: badge > 0,
              backgroundColor: c.primary,
              textColor: c.textOnPrimary,
              label: Text(
                badge > 99 ? '99+' : '$badge',
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
              ),
              child: Icon(
                icon,
                size: 22,
                color: selected ? c.primary : c.iconInactive,
              ),
            ),
            if (selected) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: c.primary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
