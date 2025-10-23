import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';


class productTitleAndDescription extends StatelessWidget {
  const productTitleAndDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Basic Information Text
            Text('Basic Information', style: Theme.of(context).textTheme.headlineSmall,),
            SizedBox(height: danSizes.spacebtwItems,),


            // product Title Input Field
            TextFormField(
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
