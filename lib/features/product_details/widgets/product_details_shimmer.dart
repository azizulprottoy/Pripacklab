import 'package:flutter/material.dart';

import '../../../shared/widgets/shimmer_box.dart';

/// Mirrors ProductDetailsView's image + thumbnails + title/price/options layout.
class ProductDetailsShimmer extends StatelessWidget {
  const ProductDetailsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: ListView(
        children: [
          const AspectRatio(aspectRatio: 1, child: ShimmerBox(borderRadius: BorderRadius.zero)),
          SizedBox(
            height: 64,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: 4,
              itemBuilder: (context, index) => const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: ShimmerBox(width: 56, height: 56, borderRadius: BorderRadius.all(Radius.circular(8))),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ShimmerBox(height: 22, width: 220),
                const SizedBox(height: 12),
                const ShimmerBox(height: 18, width: 100),
                const SizedBox(height: 18),
                const ShimmerBox(height: 14, width: 120),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List.generate(4, (_) => const ShimmerBox(width: 64, height: 36, borderRadius: BorderRadius.all(Radius.circular(8)))),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(child: ShimmerBox(height: 46, borderRadius: const BorderRadius.all(Radius.circular(10)))),
                    const SizedBox(width: 12),
                    Expanded(child: ShimmerBox(height: 46, borderRadius: const BorderRadius.all(Radius.circular(10)))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
