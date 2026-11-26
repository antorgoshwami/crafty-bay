import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:flutter/material.dart';

/// Round primary icon button for the [BottomActionBar] action slot
/// (the "+" next to Reviews). Defaults to [Icons.add].
class BottomBarCircleButton extends StatelessWidget {
  const BottomBarCircleButton({
    super.key,
    required this.onPressed,
    this.icon = Icons.add,
  });

  final VoidCallback? onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Material(
      color: c.primary,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, size: 20, color: c.textOnPrimary),
        ),
      ),
    );
  }
}
