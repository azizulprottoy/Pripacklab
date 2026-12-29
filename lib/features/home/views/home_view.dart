import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/routes_path.dart';
import '../../../core/language/language_controller.dart';
import '../../../res/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../../support_chat/controllers/support_chat_controller.dart';
import '../controllers/home_controller.dart';
import '../widgets/banner_carousel.dart';
import '../widgets/category_grid.dart';
import '../widgets/home_product_row.dart';
import '../widgets/home_shimmer.dart';
import '../widgets/popup_ad_dialog.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final HomeController controller;
  Worker? _adsWorker;
  bool _popupShown = false;

  @override
  void initState() {
    super.initState();
    controller = Get.find<HomeController>();
    _adsWorker = ever(controller.ads, (_) => _maybeShowPopup());
    _maybeShowPopup();
  }

  void _maybeShowPopup() {
    final ad = controller.popupAd;
    if (_popupShown || ad == null || controller.popupDismissed.value) return;
    _popupShown = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      showPopupAd(context, ad, controller.dismissPopup);
    });
  }

  @override
  void dispose() {
    _adsWorker?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
            tooltip: 'Support chat',
            onPressed: () => Get.find<SupportChatController>().toggleOpen(),
            icon: const Icon(Icons.chat_bubble_outline, color: AppColors.textMuted),
          ),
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
