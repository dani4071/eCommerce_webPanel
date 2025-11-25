import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/create_banner/widgets/create_banner_form.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/edit_banner/widgets/edit_banner_form.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../../../../models/banner_model.dart';


class editBannerDesktopScreen extends StatelessWidget {
  const editBannerDesktopScreen({super.key, required this.banner});

  final bannerModel banner;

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
              danBreadCrumbsWithHeading(heading: 'Edit Banner', breadcrumbItems: [danRoutes.banners, 'Edit Banner']),
              SizedBox(height: danSizes.spacebtwsections,),


              // Form
              editBannerForm(banner: banner),
            ],
          ),
        ),
      ),
    );
  }
}
