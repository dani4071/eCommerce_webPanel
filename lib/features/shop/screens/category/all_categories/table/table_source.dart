import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/category/category_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/all_categories/widgets/table_action_icon_button.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';


class categoryRows extends DataTableSource {
  final controller = categoryController.instance;

  @override
  DataRow? getRow(int index) {
    final category = controller.filteredItems[index];
    final parentCategory = controller.allItems.firstWhereOrNull((item) => item.id == category.parentId);
    return DataRow2(
      //// the index, everythings false
      selected: controller.selectedRows[index],
      //// takes the value now and assigns it to the said false that becomes true now when it's toggles, you get it and if its null we assume its false, that's the ??
      onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
          Row(
            children: [
              // danRoundedImage(
              //   width: 50,
              //   height: 50,
              //   padding: danSizes.sm,
              //   image: danImage.t2AppLogo,
              //   imageType: ImageType.asset,
              //   borderRadius: danSizes.borderRadiusMd,
              //   backgroundColor: danColors.primaryBackground,
              // ),
              danRoundedImage(
                width: 50,
                height: 50,
                padding: danSizes.sm,
                image: category.image,
                imageType: ImageType.network,
                borderRadius: danSizes.borderRadiusMd,
                backgroundColor: danColors.primaryBackground,
              ),

              SizedBox(width: danSizes.spacebtwItems,),

              Expanded(
                child: Text(
                  category.name,
                  style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: danColors.primary),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            ],
          )
        ),

        DataCell(Text(parentCategory != null ? parentCategory.name : '')),
        DataCell( category.isFeatured ? Icon(Iconsax.heart5, color: danColors.primary,) : Icon(Iconsax.heart)),
        DataCell(Text(category.createdAt == null ? '' : category.formattedDate)),
        DataCell(
          danTableActionbuttons(
            onEditPressed: () => Get.toNamed(danRoutes.editCategory, arguments: category),
            onDeletePressed: () => controller.confirmAndDeleteItem(category),
          )

        )
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => controller.filteredItems.length;

  @override
  int get selectedRowCount => 0;




}