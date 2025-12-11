import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/edit_product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class productBottomNavigationButtons extends StatelessWidget {
  const productBottomNavigationButtons({super.key, required this.product});

  final productModel product;

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      child: Row(
        children: [
          // Discard button
          OutlinedButton(onPressed: () {}, child: Text('Discard')),
          SizedBox(width: danSizes.spacebtwItems / 2),

          // save change buttons
          SizedBox(
            width: 160,
            child: ElevatedButton(
              onPressed: () =>
                  editProductController.instance.editProduct(product),
              child: Text('Save Changes'),
            ),
          ),
        ],
      ),
    );
  }
}
