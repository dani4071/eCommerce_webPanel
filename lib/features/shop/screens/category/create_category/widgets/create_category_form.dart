import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/shimmers/shimmer_effect.dart';
import 'package:ecommerce_admin_panel/common/widgets/uploader/image_uploader.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../controller/category/category_controller.dart';
import '../../../../controller/category/create_category_controller.dart';

class createCategoryForm extends StatelessWidget {
  const createCategoryForm({super.key});

  @override
  Widget build(BuildContext context) {
    final createController = Get.put(createCategoryController());
    final categoryyController = Get.put(categoryController());

    return danCircularContainer(
      width: 500,
      backgroundColor: Colors.pink,
      padding: EdgeInsets.all(danSizes.defaultSpace),
      child: Form(
        key: createController.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading
            SizedBox(height: danSizes.sm),
            Text(
              'Create New Category',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: danSizes.spacebtwsections),

            // Name Text
            TextFormField(
              controller: createController.name,
              validator: (value) =>
                  danValidator.validateEmptyText('Name', value),
              decoration: InputDecoration(
                labelText: 'Category Name',
                prefixIcon: Icon(Iconsax.category),
              ),
            ),
            SizedBox(height: danSizes.spacebtwItems),

            // categories dropdown
            Obx(
              () => categoryyController.isLoading.value
                  ? danShimmerEffect(width: double.infinity, height: 55)
                  : DropdownButtonFormField(
                      decoration: InputDecoration(
                        hintText: 'Parent Category',
                        labelText: 'Parent Category',
                        prefixIcon: Icon(Iconsax.bezier),
                      ),
                      onChanged: (newValue) =>
                          createController.selectedParent.value = newValue!,
                      items: categoryyController.allItems
                          .map(
                            (item) => DropdownMenuItem(
                              value: item,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [Text(item.name)],
                              ),
                            ),
                          )
                          .toList(),
                    ),
            ),

            SizedBox(height: danSizes.spacebtwInputFields * 2),
            Obx(
              () => danImageUploader(
                width: 80,
                height: 80,
                bottom: 0,
                image: createController.imageURL.value.isNotEmpty
                    ? createController.imageURL.value
                    : danImage.galleryPhoto,
                imageType: createController.imageURL.value.isNotEmpty ? ImageType.network : ImageType.asset,
                onIconButtonPressed: () => createController.pickImage(),
              ),
            ),
            SizedBox(height: danSizes.spacebtwInputFields),

            Obx(
              () => CheckboxMenuButton(
                value: createController.isFeatured.value,
                onChanged: (value) => createController.isFeatured.value = value ?? false,
                child: Text('Featured'),
              ),
            ),
            SizedBox(height: danSizes.spacebtwInputFields * 2),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () => createController.createCategory(), child: Text('Create')),
            ),

            SizedBox(height: danSizes.spacebtwInputFields * 2),
          ],
        ),
      ),
    );
  }
}
