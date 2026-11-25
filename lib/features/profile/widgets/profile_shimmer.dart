import 'package:flutter/material.dart';

import '../../../res/theme/app_colors.dart';
import '../../../shared/widgets/shimmer_box.dart';

/// Mirrors ProfileView's user card + order tabs + order card layout.
class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                const ShimmerBox(width: 56, height: 56, borderRadius: BorderRadius.all(Radius.circular(28))),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const ShimmerBox(height: 16, width: 140),
                      const SizedBox(height: 8),
                      ShimmerBox(height: 12, width: 180),
                      const SizedBox(height: 6),
                      ShimmerBox(height: 12, width: 120),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 3,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) => const ShimmerBox(width: 90, height: 56, borderRadius: BorderRadius.all(Radius.circular(12))),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ShimmerBox(height: 16, width: 120),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ShimmerBox(width: 56, height: 56, borderRadius: BorderRadius.all(Radius.circular(10))),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const ShimmerBox(height: 14, width: double.infinity),
                          const SizedBox(height: 8),
                          ShimmerBox(height: 12, width: 100),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ShimmerBox(height: 60, width: double.infinity),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
