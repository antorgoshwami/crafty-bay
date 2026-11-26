import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:flutter/material.dart';

/// Row of rounded pill size chips; the selected one fills with the active primary color.
class SizeSelector extends StatelessWidget {
  const SizeSelector({
    super.key,
    required this.sizes,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> sizes;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Wrap(
      spacing: 10,
      runSpacing: 8,
      children: [
        for (var i = 0; i < sizes.length; i++)
          GestureDetector(
            onTap: () => onSelected(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              constraints: const BoxConstraints(minWidth: 42, minHeight: 36),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: i == selectedIndex ? c.primary : c.surface,
                border: Border.all(
                  color: i == selectedIndex ? c.primary : c.border,
                ),
              ),
              child: Text(
                sizes[i],
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: i == selectedIndex ? c.textOnPrimary : c.textPrimary,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
