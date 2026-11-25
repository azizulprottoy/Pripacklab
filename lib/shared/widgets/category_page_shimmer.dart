import 'package:flutter/material.dart';

import 'product_grid_shimmer.dart';
import 'shimmer_box.dart';

/// Mirrors CategoryDetailsView/RelatedProductsView's cover image + title +
/// product grid layout.
class CategoryPageShimmer extends StatelessWidget {
  const CategoryPageShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: ListView(
        children: [
          const AspectRatio(aspectRatio: 16 / 9, child: ShimmerBox(borderRadius: BorderRadius.zero)),
          const Padding(
            padding: EdgeInsets.all(14),
            child: ShimmerBox(height: 22, width: 180),
          ),
          const ProductGridShimmer(),
        ],
      ),
    );
  }
}
