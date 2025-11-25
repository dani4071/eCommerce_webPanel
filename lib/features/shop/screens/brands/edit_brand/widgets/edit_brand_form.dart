import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/choice_chip/choice_chip.dart';
import 'package:ecommerce_admin_panel/common/widgets/uploader/image_uploader.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/brand/edit_brand_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/category/category_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';


class editBrandForm extends StatelessWidget {
  const editBrandForm({super.key, required this.brand});


  final brandModel brand;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(editBrandController());
    controller.init(brand);
    return danCircularContainer(
      width: 500,
      backgroundColor: Colors.pink,
      padding: EdgeInsets.all(danSizes.defaultSpace),
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading
            SizedBox(height: danSizes.sm,),
            Text('Update Brand', style: Theme
                .of(context)
                .textTheme
                .headlineMedium,),
            SizedBox(height: danSizes.spacebtwsections,),


            // Name Text
            TextFormField(
              controller: controller.name,
              validator: (value) =>
                  danValidator.validateEmptyText('Name', value),
              decoration: InputDecoration(labelText: 'Brand Name',
                  prefixIcon: Icon(Iconsax.box)),
            ),
            SizedBox(height: danSizes.spacebtwItems,),

            Text('Select Categories', style: Theme.of(context).textTheme.titleMedium,),
            SizedBox(height: danSizes.spacebtwInputFields / 2,),

            Obx(
              () => Wrap(
                spacing: danSizes.sm,
                children: categoryController.instance.allItems.map((element) => Padding(
                  padding: EdgeInsets.only(bottom: danSizes.sm),
                  child: danChoiceChip(
                    text: element.name,
                    selected: controller.selectedCategories.contains(element),
                    onSelected: (value) => controller.toggleSelection(element),
                  ),
                )).toList(),
              ),
            ),

            SizedBox(height: danSizes.spacebtwInputFields * 2,),
            Obx(
              ()=> danImageUploader(
                width: 80,
                height: 80,
                image: controller.imageURL.value.isNotEmpty ? controller.imageURL.value : danImage.t2AppLogo,
                imageType: controller.imageURL.value.isNotEmpty ? ImageType.network : ImageType.asset,
                onIconButtonPressed: () => controller.pickImage(),
              ),
            ),
            SizedBox(height: danSizes.spacebtwInputFields,),

            Obx(
              () => CheckboxMenuButton(
                value: controller.isFeatured.value,
                onChanged: (value) => controller.isFeatured.value = value ?? false,
                child: Text('Featured'),
              ),
            ),
            SizedBox(height: danSizes.spacebtwInputFields * 2,),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () => controller.updateBrand(brand), child: Text('Update')),
            ),
            SizedBox(height: danSizes.spacebtwInputFields * 2,),
          ],
        ),
      ),
    );
  }
}
