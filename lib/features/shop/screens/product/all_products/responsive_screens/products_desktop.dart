import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/loader.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/all_categories/widgets/table_header.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';
import '../table/products_table.dart';

class productsDesktopScreen extends StatelessWidget {
  const productsDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(productController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BreadCrumbs
              danBreadCrumbsWithHeading(
                heading: 'Products',
                breadcrumbItems: ['Products'],
              ),
              SizedBox(height: danSizes.spacebtwItems),

              Obx(() {

                if(controller.isLoading.value) return danLoaderAnimation();

                return danCircularContainer(
                  child: Column(
                    children: [
                      // Table Header
                      danTableHeader(
                        buttonText: 'Create Product',
                        onPressed: () => Get.toNamed(danRoutes.createProduct),
                        searchOnChanged: (query) => controller.searchQuery(query),
                      ),
                      SizedBox(height: danSizes.spacebtwItems),

                      // Table
                      productsTable(),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
