import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/circular_loader.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/customer/customer_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/widgets/table_header.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../table/data_table.dart';

class customersDesktopScreen extends StatelessWidget {
  const customersDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(customerController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BreadCrumbs
              danBreadCrumbsWithHeading(
                heading: 'Customers',
                breadcrumbItems: ['Customers'],
              ),
              SizedBox(height: danSizes.spacebtwItems),

              danCircularContainer(
                child: Column(
                  children: [
                    // Table Header
                    danTableHeader(
                      showLeftWidget: false,
                      searchController: controller.searchTextController,
                      searchOnChanged: (query) => controller.searchQuery(query),
                    ),
                    SizedBox(height: danSizes.spacebtwItems),

                    // Table
                    Obx(() {
                      // show loader
                      if(controller.isLoading.value) return const danCircularLoader();

                      return customerTable();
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
