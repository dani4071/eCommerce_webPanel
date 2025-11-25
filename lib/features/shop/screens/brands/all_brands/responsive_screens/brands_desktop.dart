import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/loader.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/brand/brand_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/all_brands/widgets/table_header.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../table/data_table.dart';

class brandDesktopScreen extends StatelessWidget {
  const brandDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(brandController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BreadCrumbs
              danBreadCrumbsWithHeading(
                heading: 'Brands',
                breadcrumbItems: ['Brands'],
              ),
              SizedBox(height: danSizes.spacebtwItems),

              // Table Body

              // show loader
              danCircularContainer(
                child: Column(
                  children: [
                    // Table Header
                    danTableHeader(
                      buttonText: 'Create New Brands',
                      onPressed: () => Get.toNamed(danRoutes.createBrand),
                      searchOnChanged: (query) => controller.searchQuery(query),
                    ),
                    SizedBox(height: danSizes.spacebtwItems),

                    Obx(() {
                      // show loader
                      if (controller.isLoading.value)
                        return danLoaderAnimation();
                      return brandTable();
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
