import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/routes/routes_path.dart';
import '../../../res/theme/app_colors.dart';
import '../../../shared/models/banner_model.dart';

class BannerCarousel extends StatelessWidget {
  final List<BannerModel> banners;

  const BannerCarousel({super.key, required this.banners});

  void _handleTap(String rawLink) {
    final link = rawLink.trim();
    if (link.isEmpty) return;
    if (link.startsWith('http://') || link.startsWith('https://')) {
      final uri = Uri.tryParse(link);
      if (uri != null) launchUrl(uri, mode: LaunchMode.externalApplication);
      return;
    }
    if (link.startsWith('/aboutus')) {
      Get.toNamed(RoutesPath.about);
    } else if (link.startsWith('/categorydetails/')) {
      final id = link.substring('/categorydetails/'.length);
      if (id.isNotEmpty) Get.toNamed('${RoutesPath.categoryDetails}/$id');
    } else if (link.startsWith('/productdetails/')) {
      final id = link.substring('/productdetails/'.length);
      if (id.isNotEmpty) Get.toNamed('${RoutesPath.productDetails}/$id');
    } else if (link.startsWith('/cart')) {
      Get.toNamed(RoutesPath.cart);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (banners.isEmpty) return const SizedBox.shrink();

    return CarouselSlider(
      options: CarouselOptions(
        height: 180,
        viewportFraction: 1,
        autoPlay: banners.length > 1,
        autoPlayInterval: const Duration(seconds: 4),
      ),
      items: banners.map((b) {
        final url = b.phoneUrl.isNotEmpty ? b.phoneUrl : b.webUrl;
        final child = url.isEmpty
            ? Container(color: AppColors.surfaceMuted)
            : CachedNetworkImage(
                imageUrl: url,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (_, _) => Container(color: AppColors.surfaceMuted),
                errorWidget: (_, _, _) => Container(color: AppColors.surfaceMuted),
              );
        if (b.link.trim().isEmpty) return child;
        return GestureDetector(
          onTap: () => _handleTap(b.link),
          child: child,
        );
      }).toList(),
    );
  }
}
