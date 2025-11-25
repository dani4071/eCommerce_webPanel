import 'package:ecommerce_admin_panel/features/shop/models/banner_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/edit_banner/widgets/edit_banner_form.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/edit_brand/widgets/edit_brand_form.dart';
import 'package:flutter/material.dart';

import '../../../../../../common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import '../../../../../../routes/routes.dart';
import '../../../../../../utils/constants/sizes.dart';

class editBrandDesktopScreen extends StatelessWidget {
  const editBrandDesktopScreen({super.key, required this.brand});


  final brandModel brand;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Breadcrumbs
              danBreadCrumbsWithHeading(returnToPreviousScreen: true,heading: 'Update Brand', breadcrumbItems: [danRoutes.brands, 'Update Brand']),
              SizedBox(height: danSizes.spacebtwsections,),


              // Form
              editBrandForm(brand: brand,),

            ],
          ),
        ),
      ),
    );
  }
}
