import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:crafty_bay/presentation/core/image_source.dart';
import 'package:crafty_bay/presentation/core/page_indicator.dart';
import 'package:flutter/material.dart';

/// Swipeable product photos inside a soft rounded stage with an animated indicator underneath.
class ProductImageCarousel extends StatefulWidget {
  const ProductImageCarousel({super.key, required this.imagePaths});

  final List<String> imagePaths;

  @override
  State<ProductImageCarousel> createState() => _ProductImageCarouselState();
}

class _ProductImageCarouselState extends State<ProductImageCarousel> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Column(
      children: [
        Container(
          height: 230,
          decoration: BoxDecoration(
            color: c.surfaceAlt,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: c.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: PageView.builder(
            itemCount: widget.imagePaths.length,
            onPageChanged: (i) => setState(() => _currentIndex = i),
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.all(20),
              child: Image(
                image: imageProviderFor(widget.imagePaths[i]),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        PageIndicator(
          count: widget.imagePaths.length,
          currentIndex: _currentIndex,
        ),
      ],
    );
  }
}
