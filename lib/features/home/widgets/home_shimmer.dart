import 'package:flutter/material.dart';

import '../../../shared/widgets/shimmer_box.dart';

/// Mirrors HomeView's banner + category grid + product row layout.
class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(10),
            child: AspectRatio(aspectRatio: 16 / 9, child: ShimmerBox(borderRadius: BorderRadius.all(Radius.circular(16)))),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 8,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 8,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) => Column(
                children: [
                  const Expanded(child: ShimmerBox(borderRadius: BorderRadius.all(Radius.circular(14)))),
                  const SizedBox(height: 6),
                  ShimmerBox(height: 10, width: 40),
                ],
              ),
            ),
          ),
          for (var row = 0; row < 2; row++) _productRow(),
        ],
      ),
    );
  }

  Widget _productRow() {
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: ShimmerBox(height: 18, width: 140),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 230,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: 3,
              itemBuilder: (context, index) => Container(
                width: 170,
                margin: const EdgeInsets.symmetric(horizontal: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ShimmerBox(height: 170, width: 170, borderRadius: BorderRadius.all(Radius.circular(14))),
                    const SizedBox(height: 8),
                    const ShimmerBox(height: 14, width: double.infinity),
                    const SizedBox(height: 6),
                    ShimmerBox(height: 11, width: 60),
                    const SizedBox(height: 6),
                    ShimmerBox(height: 13, width: 70),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
