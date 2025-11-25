import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/loader.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/banner/banner_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/all_categories/widgets/table_header.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get_storage/get_storage.dart';

import '../table/data_table.dart';


class bannersDesktopScreen extends StatelessWidget {
  const bannersDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(bannerController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // BreadCrumbs
              danBreadCrumbsWithHeading(heading: 'Banners', breadcrumbItems: ['Banners']),
              SizedBox(height: danSizes.spacebtwItems,),

              Obx(() {

                // show loader
                if(controller.isLoading.value) return danLoaderAnimation();

                  return danCircularContainer(
                    child: Column(
                      children: [
                        // Table Header
                        danTableHeader(buttonText: 'Create New Banner', onPressed: ()=> Get.toNamed(danRoutes.createBanner),),
                        SizedBox(height: danSizes.spacebtwItems,),


                        // Table
                        bannersTable(),
                      ],
                    ),
                  );
                }
              )
            ],
          ),
        ),
      ),
    );
  }
}
