import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/create_brand/widgets/create_brand_form.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';


class createBrandMobileScreen extends StatelessWidget {
  const createBrandMobileScreen({super.key});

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
              danBreadCrumbsWithHeading(returnToPreviousScreen: true,heading: 'Create Brand', breadcrumbItems: [danRoutes.categories, 'Create Brand']),
              SizedBox(height: danSizes.spacebtwsections,),


              // Form
              createBrandForm(),
            ],
          ),
        ),
      ),
    );
  }
}
