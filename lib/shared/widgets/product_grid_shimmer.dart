import 'package:flutter/material.dart';

import 'shimmer_box.dart';

/// Mirrors [ProductGrid]'s 2-column layout and [ProductCard]'s proportions
/// (square image + two text lines + price line) so the skeleton doesn't
/// jump when real content swaps in.
class ProductGridShimmer extends StatelessWidget {
  final int itemCount;

  const ProductGridShimmer({super.key, this.itemCount = 6});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      itemCount: itemCount,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.74,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemBuilder: (context, index) => const _ProductCardBone(),
    );
  }
}

class _ProductCardBone extends StatelessWidget {
  const _ProductCardBone();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AspectRatio(aspectRatio: 1, child: ShimmerBox(borderRadius: BorderRadius.all(Radius.circular(14)))),
          const SizedBox(height: 8),
          const ShimmerBox(height: 14, width: double.infinity),
          const SizedBox(height: 6),
          ShimmerBox(height: 11, width: 60),
          const SizedBox(height: 6),
          ShimmerBox(height: 13, width: 70),
        ],
      ),
    );
  }
}
