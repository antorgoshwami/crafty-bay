import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:flutter/material.dart';

/// Reusable product tile: image stage with floating wishlist heart, title,
/// price and rating.
///
/// Used by Home, Product list, Wishlist, etc. Receives all data and
/// callbacks via parameters — no provider access or hardcoded text.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    this.rating,
    this.width,
    this.isWished = false,
    this.onTap,
    this.onWishTap,
  });

  static const double _imageAspectRatio = 1.15;
  static const double _contentPaddingTop = 8;
  static const double _contentPaddingBottom = 10;
  static const double _titlePriceGap = 6;
  static const double _bottomMinHeight = 18;
  static const int _titleMaxLines = 2;
  static const TextStyle _titleStyle = TextStyle(
    fontSize: 11.5,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle _priceStyle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
  );

  /// Total vertical extent of a [ProductCard] at the given [width], accounting
  /// for the active font metrics and [MediaQuery.textScalerOf] so grid cells
  /// never overflow.
  static double tileHeight(BuildContext context, {required double width}) {
    final textScaler = MediaQuery.textScalerOf(context);
    final baseStyle = DefaultTextStyle.of(context).style;
    final textDirection = Directionality.of(context);

    double measureLines(TextStyle style, int lines) {
      final painter = TextPainter(
        text: TextSpan(
          text: List.filled(lines, 'Ag').join('\n'),
          style: baseStyle.merge(style),
        ),
        maxLines: lines,
        textDirection: textDirection,
        textScaler: textScaler,
      )..layout();
      final measured = painter.height;
      painter.dispose();

      final minHeight = textScaler.scale(style.fontSize!) * 1.6 * lines;
      return measured > minHeight ? measured : minHeight;
    }

    final imageHeight = width / _imageAspectRatio;
    final titleHeight = measureLines(_titleStyle, _titleMaxLines);
    final priceHeight = measureLines(_priceStyle, 1);
    final bottomRowHeight = priceHeight > _bottomMinHeight
        ? priceHeight
        : _bottomMinHeight;

    return (imageHeight +
            _contentPaddingTop +
            _contentPaddingBottom +
            titleHeight +
            _titlePriceGap +
            bottomRowHeight +
            6)
        .ceilToDouble();
  }

  final ImageProvider image;
  final String title;
  final String price;

  /// Hidden when null (the products API has no rating yet).
  final double? rating;

  /// Fixed width (e.g. in a horizontal list). Leave null inside a grid.
  final double? width;
  final bool isWished;
  final VoidCallback? onTap;
  final VoidCallback? onWishTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: c.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: c.border),
          boxShadow: [
            BoxShadow(
              color: c.shadow,
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: _imageAspectRatio,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    color: c.surfaceAlt,
                    padding: const EdgeInsets.all(10),
                    child: Image(
                      image: image,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.image_not_supported_outlined,
                        color: c.iconInactive,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 7,
                    right: 7,
                    child: GestureDetector(
                      onTap: onWishTap,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: c.surface.withValues(alpha: 0.92),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: c.shadow,
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          isWished ? Icons.favorite : Icons.favorite_border,
                          size: 15,
                          color: isWished ? c.error : c.iconInactive,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                10,
                _contentPaddingTop,
                10,
                _contentPaddingBottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: _titleMaxLines,
                    overflow: TextOverflow.ellipsis,
                    style: _titleStyle.copyWith(color: c.textPrimary),
                  ),
                  const SizedBox(height: _titlePriceGap),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Row(
                      children: [
                        Text(
                          price,
                          style: _priceStyle.copyWith(color: c.primary),
                        ),
                        if (rating != null) ...[
                          const SizedBox(width: 8),
                          Icon(Icons.star_rounded, size: 15, color: c.accent),
                          const SizedBox(width: 2),
                          Text(
                            rating.toString(),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: c.textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
