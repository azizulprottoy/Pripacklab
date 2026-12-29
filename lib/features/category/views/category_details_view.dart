import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/routes_path.dart';
import '../../../core/language/language_controller.dart';
import '../../../res/theme/app_colors.dart';
import '../../../res/theme/app_text_styles.dart';
import '../../../shared/widgets/app_network_image.dart';
import '../../../shared/widgets/cart_icon_button.dart';
import '../../../shared/widgets/category_page_shimmer.dart';
import '../../../shared/widgets/product_grid.dart';
import '../controllers/category_products_controller.dart';

class CategoryDetailsView extends StatelessWidget {
  const CategoryDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final id = Get.parameters['id'] ?? '';
    final controller = Get.find<CategoryProductsController>(tag: 'cat_$id');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Category'),
        actions: [
          IconButton(
            onPressed: () => Get.toNamed(RoutesPath.search),
            icon: const Icon(Icons.search, color: AppColors.textMuted),
          ),
          const CartIconButton(),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) return const CategoryPageShimmer();
        if (controller.error.value.isNotEmpty) {
          return Center(child: Text(controller.error.value));
        }

        final category = controller.category.value;

        return RefreshIndicator(
          onRefresh: controller.fetch,
          child: ListView(
            children: [
              if (category != null && category.coverUrl.isNotEmpty)
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: AppNetworkImage(
                    url: category.coverUrl,
                    errorBuilder: (_) => Container(color: AppColors.surfaceMuted),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
                child: Text(
                  category != null ? LanguageController.to.pick(category.catname, category.catnameBn) : '',
                  style: AppTextStyles.heading,
                ),
              ),
              if (controller.subCategories.length > 1)
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    itemCount: controller.subCategories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, index) {
                      final sub = controller.subCategories[index];
                      final count = sub == 'All'
                          ? controller.products.length
                          : controller.products.where((p) => (p.subCategory ?? '').trim() == sub).length;
                      final selected = controller.selectedSubCategory.value == sub;
                      return ChoiceChip(
                        label: Text('$sub ($count)'),
                        selected: selected,
                        selectedColor: AppColors.primary,
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : AppColors.textDark,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                        onSelected: (_) => controller.selectedSubCategory.value = sub,
                      );
                    },
                  ),
                ),
              const SizedBox(height: 6),
              ProductGrid(products: controller.filteredProducts),
            ],
          ),
        );
      }),
    );
  }
}
