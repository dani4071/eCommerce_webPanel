import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../../../common/widgets/loaders/loader.dart';
import '../../../../controller/order/order_controller.dart';
import '../../../banner/all_banners/widgets/table_header.dart'
    show danTableHeader;
import '../table/data_table.dart';

class ordersMobileScreen extends StatelessWidget {
  const ordersMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(orderController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            children: [
              // BreadCrumbs
              danBreadCrumbsWithHeading(
                heading: 'Orders',
                breadcrumbItems: ['Orders'],
              ),
              SizedBox(height: danSizes.spacebtwsections),

              // Table body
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

                    // Mobile
                    Obx(() {
                      if (controller.isLoading.value)
                        return danLoaderAnimation();

                      return orderTable();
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
