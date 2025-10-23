import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';


class productCategories extends StatelessWidget {
  const productCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Categories', style: Theme.of(context).textTheme.headlineSmall,),
          SizedBox(height: danSizes.spacebtwItems,),


          // MultiSelectDialogField for selecting categories
          MultiSelectDialogField(
            buttonText: Text('Select Categories'),
            title: Text('Categories'),
            items: [
              MultiSelectItem(categoryModel(id: '', name: '', image: ''), 'Shoes'),
              MultiSelectItem(categoryModel(id: '', name: '', image: ''), 'Shirts'),
            ],
            listType: MultiSelectListType.CHIP,
            onConfirm: (value) {},
          )
        ],
      ),
    );
  }
}
