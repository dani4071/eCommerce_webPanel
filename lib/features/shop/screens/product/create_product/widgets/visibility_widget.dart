import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';


class productVisibilityWidget extends StatelessWidget {
  const productVisibilityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Visibility Header
          Text('Visibility', style: Theme.of(context).textTheme.headlineSmall,),
          SizedBox(height: danSizes.spacebtwItems,),



          // Radio buttons for product visibility
          Column(
            children: [
              _buildVisibilityRadioButton(ProductVisibilty.published, 'Published'),
              _buildVisibilityRadioButton(ProductVisibilty.hidden, 'Hidden'),
            ],
          )
        ],
      ),
    );
  }

  // Helper method to build radio button for product visiblity
  Widget _buildVisibilityRadioButton(ProductVisibilty value, String label) {
    return RadioMenuButton(
      value: value,
      groupValue: ProductVisibilty.published,
      onChanged: (selection) {},
      child: Text(label),
    );
  }
}
