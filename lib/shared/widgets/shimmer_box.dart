import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../res/theme/app_colors.dart';

/// Wraps a skeleton layout in a single shimmer animation — one shimmer per
/// screen, not one per bone, so the sweep stays in sync across the page.
class AppShimmer extends StatelessWidget {
  final Widget child;

  const AppShimmer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.surfaceMuted,
      highlightColor: Colors.white,
      child: child,
    );
  }
}

/// A single skeleton "bone" — a plain rounded rect for Shimmer to sweep over.
class ShimmerBox extends StatelessWidget {
  final double? width;
  final double? height;
  final BorderRadius borderRadius;

  const ShimmerBox({
    super.key,
    this.width,
    this.height,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: Colors.white, borderRadius: borderRadius),
    );
  }
}
