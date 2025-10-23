import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/uploader/image_uploader.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/category/category_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/category/edit_category_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class editCategoryForm extends StatelessWidget {
  const editCategoryForm({super.key, required this.category});

  final categoryModel category;

  @override
  Widget build(BuildContext context) {
    final editController = Get.put(editCategoryController());
    final categoryControllerr = Get.put(categoryController());
    editController.init(category);
    return danCircularContainer(
      width: 500,
      backgroundColor: Colors.pink,
      padding: EdgeInsets.all(danSizes.defaultSpace),
      child: Form(
        key: editController.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading
            SizedBox(height: danSizes.sm),
            Text(
              'Update Category',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: danSizes.spacebtwsections),

            // Name Text
            TextFormField(
              validator: (value) =>
                  danValidator.validateEmptyText('Name', value),
              controller: editController.name,
              decoration: InputDecoration(
                labelText: 'Category Name',
                prefixIcon: Icon(Iconsax.category),
              ),
            ),
            SizedBox(height: danSizes.spacebtwItems),

            Obx(
              () => DropdownButtonFormField(
                decoration: InputDecoration(
                  hintText: 'Parent Category',
                  labelText: 'Parent Category',
                  prefixIcon: Icon(Iconsax.bezier),
                ),
                onChanged: (newValue) => editController.selectedParent.value = newValue!,
                value: editController.selectedParent.value.id.isNotEmpty
                    ? editController.selectedParent.value
                    : null,
                items: categoryControllerr.allItems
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
                // default logo
                image: editController.imageURL.value.isNotEmpty
                    ? editController.imageURL.value
                    : danImage.t2AppLogo,
                imageType: editController.imageURL.value.isNotEmpty
                    ? ImageType.network
                    : ImageType.asset,
                onIconButtonPressed: () => editController.pickImage(),
              ),
            ),
            SizedBox(height: danSizes.spacebtwInputFields),

            // Obx(
            //   () => CheckboxMenuButton(
            //     value: true,
            //     onChanged: (value) =>
            //         editController.isFeatured.value = value ?? false,
            //     child: Text('Featured'),
            //   ),
            // ),
            Obx(
              () => CheckboxMenuButton(
                value: editController.isFeatured.value,
                onChanged: (value) => editController.isFeatured.value = value ?? false,
                child: Text('Featured'),
              ),
            ),
            SizedBox(height: danSizes.spacebtwInputFields * 2),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => editController.updateCategory(category),
                child: Text('Update'),
              ),
            ),

            SizedBox(height: danSizes.spacebtwInputFields * 2),
          ],
        ),
      ),
    );
  }
}
