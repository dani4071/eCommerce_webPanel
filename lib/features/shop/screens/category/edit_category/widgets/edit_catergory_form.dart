import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/uploader/image_uploader.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';


class editCategoryForm extends StatelessWidget {
  const editCategoryForm({super.key, required this.category});

  final categoryModel category;

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      width: 500,
      backgroundColor: Colors.pink,
      padding: EdgeInsets.all(danSizes.defaultSpace),
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading
            SizedBox(height: danSizes.sm,),
            Text('Update New Category', style: Theme.of(context).textTheme.headlineMedium,),
            SizedBox(height: danSizes.spacebtwsections,),


            // Name Text
            TextFormField(
              validator: (value) => danValidator.validateEmptyText('Name', value),
              decoration: InputDecoration(labelText: 'Category Name', prefixIcon: Icon(Iconsax.category)),
            ),
            SizedBox(height: danSizes.spacebtwItems,),

            DropdownButtonFormField(
              decoration: InputDecoration(hintText: 'Parent Category', labelText: 'Parent Category', prefixIcon: Icon(Iconsax.bezier),),
              onChanged: (newValue) {},
              items: [
                DropdownMenuItem(
                  value: '',
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('item.name'),
                    ],
                  ),
                )
              ],
            ),

            SizedBox(height: danSizes.spacebtwInputFields * 2,),
            danImageUploader(
              width: 80,
              height: 80,
              bottom: 0,
              image: danImage.galleryPhoto,
              imageType: ImageType.asset,
              onIconButtonPressed: (){},
            ),
            SizedBox(height: danSizes.spacebtwInputFields,),

            CheckboxMenuButton(
              value: true,
              onChanged: (value) {},
              child: Text('Featured'),
            ),
            SizedBox(height: danSizes.spacebtwInputFields * 2,),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: (){}, child: Text('Create')),
            ),



            SizedBox(height: danSizes.spacebtwInputFields * 2,),
          ],
        ),
      ),
    );
  }
}
