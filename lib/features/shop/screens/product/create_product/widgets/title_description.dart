import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/create_product_controller.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class productTitleAndDescription extends StatelessWidget {
  const productTitleAndDescription({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(createProductController());

    return danCircularContainer(
      backgroundColor: Colors.red,
      child: Form(
        key: controller.titleDescriptionFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Basic Information Text
            Text('Basic Information', style: Theme.of(context).textTheme.headlineSmall,),
            SizedBox(height: danSizes.spacebtwItems,),


            // product Title Input Field
            TextFormField(
              controller: controller.title,
              validator: (value) => danValidator.validateEmptyText('Product Title', value),
              decoration: InputDecoration(labelText: 'Product Title'),
            ),
            SizedBox(height: danSizes.spacebtwInputFields,),


            // Product Description Input Field
            SizedBox(
              height: 300,
              child: TextFormField(
                expands: true,
                maxLines: null,
                controller: controller.description,
                textAlign: TextAlign.start,
                keyboardType: TextInputType.multiline,
                textAlignVertical: TextAlignVertical.top,
                validator: (value) => danValidator.validateEmptyText('Product Description', value),
                decoration: InputDecoration(
                  labelText: 'Product Description',
                  hintText: 'Add your Product Description here...',
                  alignLabelWithHint: true,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
