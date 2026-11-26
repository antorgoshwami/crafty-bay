import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:flutter/material.dart';

/// Compact primary action button for the [BottomActionBar] action slot
/// (Checkout, Add To Cart).
///
/// Pass `onPressed: null` to disable it.
class BottomBarButton extends StatelessWidget {
  const BottomBarButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.width = 148,
  });

  final String label;
  final VoidCallback? onPressed;
  final double width;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return SizedBox(
      width: width,
      height: 44,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: c.primary,
          foregroundColor: c.textOnPrimary,
          disabledBackgroundColor: c.surfaceAlt,
          disabledForegroundColor: c.textHint,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
