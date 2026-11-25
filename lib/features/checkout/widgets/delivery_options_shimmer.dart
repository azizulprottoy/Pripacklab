import 'package:flutter/material.dart';

import '../../../shared/widgets/shimmer_box.dart';

/// Mirrors CheckoutView's delivery-option row layout.
class DeliveryOptionsShimmer extends StatelessWidget {
  const DeliveryOptionsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Column(
        children: List.generate(
          3,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: ShimmerBox(height: 52, width: double.infinity, borderRadius: const BorderRadius.all(Radius.circular(12))),
          ),
        ),
      ),
    );
  }
}
