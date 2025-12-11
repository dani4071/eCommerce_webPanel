import 'package:ecommerce_admin_panel/features/shop/controller/product/create_product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_controller.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class productTypeWidget extends StatelessWidget {
  const productTypeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = createProductController.instance;
    return Obx(
      ()=> Row(
        children: [
          Text('Product Type', style: Theme.of(context).textTheme.bodyMedium,),
          SizedBox(width: danSizes.spacebtwItems,),

          // Radio button for Single Product Type
          RadioMenuButton(
            value: ProductType.single,
            groupValue: controller.productType.value,
            onChanged: (value) {
              // Update the selected product type in the controller
              controller.productType.value = value ?? ProductType.single;
            },
            child: Text('Single'),
          ),

          // Radio button for variable product type
          RadioMenuButton(
            value: ProductType.variable,
            groupValue: controller.productType.value,
            onChanged: (value) {
              // Update the selected product type in the controller
              controller.productType.value = value ?? ProductType.single;
            },
            child: Text('Variable'),
          )
        ],
      ),
    );
  }
}
