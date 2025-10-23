import 'package:ecommerce_admin_panel/features/shop/models/banner_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/edit_banner/widgets/edit_banner_form.dart';
import 'package:flutter/material.dart';

import '../../../../../../common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import '../../../../../../routes/routes.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../widgets/edit_catergory_form.dart';

class editCategoryDesktopScreen extends StatelessWidget {
  const editCategoryDesktopScreen({super.key, required this.category});


  final categoryModel category;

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
              danBreadCrumbsWithHeading(returnToPreviousScreen: true,heading: 'Update Category', breadcrumbItems: [danRoutes.categories, 'Update Category']),
              SizedBox(height: danSizes.spacebtwsections,),


              // Form
              editCategoryForm(category: category,),

            ],
          ),
        ),
      ),
    );
  }
}
