import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/category/category_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/edit_product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/helpers/cloud_helper_functions.dart';
import 'package:ecommerce_admin_panel/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import '../../../../models/product_model.dart';


class productCategories extends StatelessWidget {
  const productCategories({super.key, required this.product,});

  final productModel product;

  @override
  Widget build(BuildContext context) {
    final productController = editProductController.instance;

    return danCircularContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Categories', style: Theme.of(context).textTheme.headlineSmall,),
          SizedBox(height: danSizes.spacebtwItems,),


          // MultiSelectDialogField for selecting categories
          FutureBuilder(
            future: productController.loadSelectedCategories(product.id),
            builder: (context, snapshot) {
              final widget = danCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot);
              if (widget != null) return widget;


              return MultiSelectDialogField(
                buttonText: Text('Select Categories'),
                title: Text('Categories'),
                initialValue: List<categoryModel>.from(productController.selectedCategories),
                items: categoryController.instance.allItems.map((category) => MultiSelectItem(category, category.name)).toList(),
                listType: MultiSelectListType.CHIP,
                onConfirm: (value) {
                  productController.selectedCategories.assignAll(value);
                },
              );
            }
          )
        ],
      ),
    );
  }
}
