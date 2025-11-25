import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/brand/brand_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/all_categories/widgets/table_action_icon_button.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class brandRows extends DataTableSource {
  final controller = brandController.instance;

  @override
  DataRow? getRow(int index) {
    final brand = controller.filteredItems[index];
    return DataRow2(
      selected: controller.selectedRows[index],
      onSelectChanged: (value) =>
          controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
          Row(
            children: [
              danRoundedImage(
                width: 50,
                height: 50,
                padding: danSizes.sm,
                image: brand.image,
                imageType: ImageType.network,
                borderRadius: danSizes.borderRadiusMd,
                backgroundColor: danColors.primaryBackground,
              ),
              SizedBox(width: danSizes.spacebtwItems),

              Expanded(
                child: Text(
                  brand.name,
                  style: Theme.of(
                    Get.context!,
                  ).textTheme.bodyLarge!.apply(color: danColors.primary),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        DataCell(
          Padding(
            padding: EdgeInsets.symmetric(vertical: danSizes.sm),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Wrap(
                spacing: danSizes.xs,
                direction: danDeviceUtils.isMobileScreen(Get.context!)
                    ? Axis.vertical
                    : Axis.horizontal,
                children: brand.brandCategories != null
                    ? brand.brandCategories!
                          .map(
                            (e) => Padding(
                              padding: EdgeInsets.only(
                                bottom:
                                    danDeviceUtils.isMobileScreen(Get.context!)
                                    ? 0
                                    : danSizes.xs,
                              ),
                              child: Chip(
                                label: Text(e.name),
                                padding: EdgeInsets.all(danSizes.xs),
                              ),
                            ),
                          )
                          .toList()
                    : [SizedBox()],
              ),
            ),
          ),
        ),
        DataCell(brand.isFeatured ? Icon(Iconsax.heart5, color: danColors.primary) : Icon(Iconsax.heart)),
        DataCell(Text(brand.createdAt != null ? brand.formattedDate : '')),
        DataCell(
          danTableActionbuttons(
            onEditPressed: () =>
                Get.toNamed(danRoutes.editBrand, arguments: brand),
            onDeletePressed: () => controller.confirmAndDeleteItem(brand),
          ),
        ),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => controller.filteredItems.length;

  @override
  int get selectedRowCount => controller.selectedRows.where((selected) => selected).length;
}
