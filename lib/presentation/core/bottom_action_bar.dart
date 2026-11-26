import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:flutter/material.dart';

class BottomActionBar extends StatelessWidget {
  const BottomActionBar({
    super.key,
    required this.leading,
    required this.action,
  });

  /// Left side content (price block, reviews label, ...).
  final Widget leading;

  /// Right side action (button, circle icon button, ...).
  final Widget action;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        border: Border(top: BorderSide(color: c.border)),
        boxShadow: [
          BoxShadow(
            color: c.shadow,
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      // SafeArea keeps the action clear of the home indicator.
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: leading),
              const SizedBox(width: 16),
              action,
            ],
          ),
        ),
      ),
    );
  }
}
