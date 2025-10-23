import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/choice_chip/choice_chip.dart';
import 'package:ecommerce_admin_panel/common/widgets/uploader/image_uploader.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';


class createBrandForm extends StatelessWidget {
  const createBrandForm({super.key});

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
            Text('Create New Brand', style: Theme
                .of(context)
                .textTheme
                .headlineMedium,),
            SizedBox(height: danSizes.spacebtwsections,),


            // Name Text
            TextFormField(
              validator: (value) =>
                  danValidator.validateEmptyText('Name', value),
              decoration: InputDecoration(labelText: 'Brand Name',
                  prefixIcon: Icon(Iconsax.box)),
            ),
            SizedBox(height: danSizes.spacebtwItems,),

            Text('Select Categories', style: Theme.of(context).textTheme.titleMedium,),
            SizedBox(height: danSizes.spacebtwInputFields / 2,),

            Wrap(
              spacing: danSizes.sm,
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: danSizes.sm),
                  child: danChoiceChip(text: "Shoes", selected: true, onSelected: (value) {},),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: danSizes.sm),
                  child: danChoiceChip(text: "Track Suits", selected: true, onSelected: (value) {},),
                ),
              ],
            ),

            SizedBox(height: danSizes.spacebtwInputFields * 2,),
            danImageUploader(
              width: 80,
              height: 80,
              bottom: 0,
              image: danImage.galleryPhoto,
              imageType: ImageType.asset,
              onIconButtonPressed: () {},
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
              child: ElevatedButton(onPressed: () {}, child: Text('Create')),
            ),


            SizedBox(height: danSizes.spacebtwInputFields * 2,),
          ],
        ),
      ),
    );
  }
}
