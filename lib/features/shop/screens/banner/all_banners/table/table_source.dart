import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/banner/banner_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/all_categories/widgets/table_action_icon_button.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../models/banner_model.dart';


class bannersRow extends DataTableSource {

  final controller = bannerController.instance;

  @override
  DataRow? getRow(int index) {
    final banner = controller.filteredItems[index];
    return DataRow2(
      selected: controller.selectedRows[index],
      onTap: () => Get.toNamed(danRoutes.editBanner, arguments: banner),
      onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
            Row(
              children: [
                danRoundedImage(
                  width: 180,
                  height: 100,
                  padding: danSizes.sm,
                  image: banner.imageUrl,
                  imageType: ImageType.network,
                  borderRadius: danSizes.borderRadiusMd,
                  backgroundColor: danColors.primaryBackground,
                ),
              ],
            )
        ),

        DataCell(Text(controller.formatRoute(banner.targetScreen))),
        DataCell(banner.active ? Icon(Iconsax.eye, color: danColors.primary,) : Icon(Iconsax.eye_slash)),
        DataCell(
            danTableActionbuttons(
              onEditPressed: () => Get.toNamed(danRoutes.editBanner, arguments: banner),
              onDeletePressed: () => controller.confirmAndDeleteItem(banner),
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
  int get selectedRowCount => controller.selectedRows.where((selected) => selected).length;




}