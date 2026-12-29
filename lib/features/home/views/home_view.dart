import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/routes_path.dart';
import '../../../core/language/language_controller.dart';
import '../../../res/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../controllers/home_controller.dart';
import '../widgets/banner_carousel.dart';
import '../widgets/category_grid.dart';
import '../widgets/home_product_row.dart';
import '../widgets/home_shimmer.dart';
import '../widgets/popup_ad_dialog.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    ever(controller.ads, (_) {
      final ad = controller.popupAd;
      if (ad != null && !controller.popupDismissed.value) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showPopupAd(context, ad, controller.dismissPopup);
        });
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Image(image: AssetImage('assets/logo.png'), height: 28, fit: BoxFit.contain, alignment: Alignment.centerLeft),
        actions: [
          Obx(() {
            final langCtrl = LanguageController.to;
            return TextButton(
              onPressed: langCtrl.toggle,
              style: TextButton.styleFrom(
                minimumSize: const Size(44, 32),
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              child: Text(
                langCtrl.isBn ? 'বাংলা' : 'EN',
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 13),
              ),
            );
          }),
          IconButton(
            tooltip: 'Search products',
            onPressed: () => Get.toNamed(RoutesPath.search),
            icon: const Icon(Icons.search, color: AppColors.textMuted),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) return const HomeShimmer();

        return RefreshIndicator(
          onRefresh: controller.fetchHome,
          child: ListView(
            children: [
              BannerCarousel(banners: controller.banners),
              const SizedBox(height: 14),
              CategoryGrid(categories: controller.cats),
              ...controller.categories.map((section) => HomeProductRow(section: section)),
              const SizedBox(height: 24),
            ],
          ),
        );
      }),
      bottomNavigationBar: const MainBottomNav(current: MainNavTab.home),
    );
  }
}
