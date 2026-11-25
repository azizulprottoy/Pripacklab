import 'package:flutter/material.dart';

import '../../../../shared/widgets/shimmer_box.dart';

/// Mirrors PaymentGatewayView's stacked summary/ref-code/methods/trxid cards.
class PaymentGatewayShimmer extends StatelessWidget {
  const PaymentGatewayShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          _card(height: 90),
          const SizedBox(height: 14),
          _card(height: 110),
          const SizedBox(height: 14),
          _card(height: 160),
          const SizedBox(height: 14),
          _card(height: 90),
          const SizedBox(height: 20),
          const ShimmerBox(height: 48, borderRadius: BorderRadius.all(Radius.circular(14))),
        ],
      ),
    );
  }

  Widget _card({required double height}) {
    return ShimmerBox(height: height, width: double.infinity, borderRadius: const BorderRadius.all(Radius.circular(14)));
  }
}
