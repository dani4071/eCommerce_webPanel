import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/loader.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/category/category_controller.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../table/data_table.dart';
import '../widgets/table_header.dart';

class categoriesDesktopScreen extends StatelessWidget {
  const categoriesDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(categoryController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BreadCrumbs
              danBreadCrumbsWithHeading(
                heading: 'Categories',
                breadcrumbItems: ['Categories'],
              ),
              SizedBox(height: danSizes.spacebtwItems),

              // Table Body

              // show loader
              danCircularContainer(
                child: Column(
                  children: [
                    // Table Header
                    danTableHeader(
                      buttonText: 'Create New Category',
                      onPressed: () => Get.toNamed(danRoutes.createCategory),
                      searchController: controller.searchTextController,
                      searchOnChanged: (query)=> controller.searchQuery(query),
                    ),
                    SizedBox(height: danSizes.spacebtwItems),

                    Obx(() {
                      if (controller.isLoading.value) {
                        return const danLoaderAnimation();
                      }
                      return categoryTable();
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
