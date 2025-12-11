import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/shimmers/shimmer_effect.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/category/category_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/create_product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/edit_product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class productCategories extends StatelessWidget {
  const productCategories({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    // final productController = editProductController.instance;
    final productController = Get.put(editProductController());
    // Get instance of the categoryController
    final categoriesController = Get.put(categoryController());

    // fetch categories if the list is empty
    if (categoriesController.allItems.isEmpty) {
      categoriesController.fetchItems();
    }

    return danCircularContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Categories', style: Theme.of(context).textTheme.headlineSmall),
          SizedBox(height: danSizes.spacebtwItems),

          // MultiSelectDialogField for selecting categories
          Obx(
            () => categoriesController.isLoading.value
                ? danShimmerEffect(width: double.infinity, height: 50)
                : MultiSelectDialogField(
                    buttonText: Text('Select Categories'),
                    title: Text('Categories'),
                    items: categoriesController.allItems.map((category) => MultiSelectItem(category, category.name)).toList(),
                    listType: MultiSelectListType.CHIP,
                    onConfirm: (value) {
                      createProductController.instance.selectedCategories.assignAll(value);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
