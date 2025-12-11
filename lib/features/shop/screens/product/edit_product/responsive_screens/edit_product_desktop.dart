import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/create_product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/edit_product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_model.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controller/product/product_image_controller.dart';
import '../widgets/additional_images.dart';
import '../widgets/attributes_widget.dart';
import '../widgets/bottom_navigation_widget.dart';
import '../widgets/brand_widget.dart';
import '../widgets/categories_widget.dart';
import '../widgets/product_type_widget.dart';
import '../widgets/stock_pricing_widget.dart';
import '../widgets/thumbnail_widget.dart';
import '../widgets/title_description.dart';
import '../widgets/variations_widget.dart';
import '../widgets/visibility_widget.dart';


class editProductDesktopScreen extends StatelessWidget {
  const editProductDesktopScreen({super.key, required this.product});


  final productModel product;

  @override
  Widget build(BuildContext context) {
    final controller = productImageController.instance;
    return Scaffold(
      bottomNavigationBar: productBottomNavigationButtons(product: product,),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Breadcrumbs
              danBreadCrumbsWithHeading(
                returnToPreviousScreen: true,
                heading: 'Edit Product',
                breadcrumbItems: [danRoutes.categories, 'Edit Product'],
              ),
              SizedBox(height: danSizes.spacebtwsections),

              // Create Product
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: danDeviceUtils.isDesktopScreen(context) ? 2 : 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Basic Information
                        productTitleAndDescription(),
                        SizedBox(height: danSizes.spacebtwsections,),


                        // Stock & Pricing.
                        danCircularContainer(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Heading
                              Text('Stock & Pricing', style: Theme.of(context).textTheme.headlineSmall,),
                              SizedBox(height: danSizes.spacebtwItems,),

                              // Product Type
                              productTypeWidget(),
                              SizedBox(height: danSizes.spacebtwItems,),

                              // Stock
                              productStockAndPricing(),
                              SizedBox(height: danSizes.spacebtwsections,),

                              // Attributes
                              productAttributes(),
                              SizedBox(height: danSizes.spacebtwsections,),
                            ],
                          ),
                        ),
                        SizedBox(height: danSizes.spacebtwsections,),

                        // Variation
                        productVariation(),
                      ],
                    ),
                  ),
                  SizedBox(width: danSizes.defaultSpace,),


                  // Sidebar
                  Expanded(
                    child: Column(
                      children: [

                        // product Thumbnail
                        productThumbnailImage(),
                        SizedBox(height: danSizes.spacebtwsections,),


                        // product Images
                        danCircularContainer(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('All Product Images', style: Theme.of(context).textTheme.headlineSmall,),
                              SizedBox(height: danSizes.spacebtwItems,),

                              productAddictionImages(
                                additionalProductImagesURLs: controller.additionalProductImagesUrls,
                                onTapToAddImage: () => controller.selectMultipleProductImages(),
                                onTapToRemoveImage: (index) => controller.removeImage(index),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: danSizes.spacebtwsections,),

                        // product brand
                        productBrand(),
                        SizedBox(height: danSizes.spacebtwsections,),

                        // product categories
                        productCategories(product: product,),
                        SizedBox(height: danSizes.spacebtwsections,),

                        // product visibility
                        productVisibilityWidget(),
                        SizedBox(height: danSizes.spacebtwsections,),

                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
