import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/banner/create_banner_controller.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../widgets/create_banner_form.dart';

class createBannerDesktopScreen extends StatelessWidget {
  const createBannerDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Breadcrumbs
              danBreadCrumbsWithHeading(heading: 'Create Banner', breadcrumbItems: [danRoutes.banners, 'Create Banner']),
              SizedBox(height: danSizes.spacebtwsections,),


              // Form
              createBannerForm(),
            ],
          ),
        ),
      ),
    );
  }
}
