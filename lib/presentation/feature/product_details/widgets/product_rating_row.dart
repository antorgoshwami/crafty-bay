import 'package:crafty_bay/core/app_strings.dart';
import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:flutter/material.dart';

/// Star rating, themed "Reviews" link and wishlist heart button.
class ProductRatingRow extends StatelessWidget {
  const ProductRatingRow({
    super.key,
    required this.rating,
    required this.isWished,
    required this.onReviewsTap,
    required this.onWishTap,
  });

  final double rating;
  final bool isWished;
  final VoidCallback onReviewsTap;
  final VoidCallback onWishTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Row(
      children: [
        Icon(Icons.star_rounded, size: 20, color: c.accent),
        const SizedBox(width: 4),
        Text(
          rating.toString(),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: c.textPrimary,
          ),
        ),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: onReviewsTap,
          child: Text(
            AppStrings.reviews,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: c.primary,
            ),
          ),
        ),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: onWishTap,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: isWished ? c.error.withValues(alpha: 0.14) : c.primarySoft,
              border: Border.all(color: isWished ? c.error : c.primary),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              isWished ? Icons.favorite : Icons.favorite_border,
              size: 16,
              color: isWished ? c.error : c.primary,
            ),
          ),
        ),
      ],
    );
  }
}
