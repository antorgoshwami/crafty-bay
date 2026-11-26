import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:flutter/material.dart';

/// Reusable category tile: elevated rounded icon box with the category name below.
///
/// Used by Home, Brands, and Categories pages. Receives all data and callbacks
/// via parameters — no provider access or hardcoded text.
class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.iconUrl,
    required this.name,
    this.size = 50,
    this.onTap,
  });

  static const double _labelGap = 6;
  static const TextStyle _labelStyle = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
  );

  /// Standard tile size for a 4-column layout on the current screen width.
  /// Tiles keep this size; leftover width becomes spacing between them.
  static double tileSize(BuildContext context) =>
      (MediaQuery.sizeOf(context).width - 100) / 4;

  /// Total vertical extent of a tile (icon box + gap + scaled single-line
  /// label) so grid layouts never overflow across fonts or text scales.
  static double tileHeight(BuildContext context, {double? size}) {
    final boxSize = size ?? tileSize(context);
    final textScaler = MediaQuery.textScalerOf(context);
    final textStyle = DefaultTextStyle.of(context).style.merge(_labelStyle);
    final painter = TextPainter(
      text: TextSpan(text: 'Ag', style: textStyle),
      maxLines: 1,
      textDirection: Directionality.of(context),
      textScaler: textScaler,
    )..layout();
    final measuredHeight = painter.height;
    painter.dispose();

    final minLineHeight = textScaler.scale(_labelStyle.fontSize!) * 1.6;
    final lineHeight = measuredHeight > minLineHeight
        ? measuredHeight
        : minLineHeight;
    return boxSize + _labelGap + lineHeight.ceilToDouble() + 4;
  }

  /// Network image URL of the category icon.
  final String iconUrl;
  final String name;

  /// Width and height of the icon box. Text is centred under it.
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: size,
            width: size,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: c.border),
              boxShadow: [
                BoxShadow(
                  color: c.shadow,
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: c.primarySoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.network(
                iconUrl,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => Icon(
                  Icons.image_not_supported_outlined,
                  size: 28,
                  color: c.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: _labelGap),
          SizedBox(
            width: size,
            child: Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _labelStyle.copyWith(color: c.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
