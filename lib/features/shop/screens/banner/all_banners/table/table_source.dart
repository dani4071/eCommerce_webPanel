import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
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
  @override
  DataRow? getRow(int index) {
    return DataRow2(
      cells: [
        DataCell(
            Row(
              children: [
                danRoundedImage(
                  width: 180,
                  height: 100,
                  padding: danSizes.sm,
                  image: danImage.t2AppLogo,
                  imageType: ImageType.asset,
                  borderRadius: danSizes.borderRadiusMd,
                  backgroundColor: danColors.primaryBackground,
                ),
              ],
            )
        ),

        DataCell(Text('Shop')),
        DataCell(Icon(Iconsax.eye, color: danColors.primary,)),
        DataCell(
            danTableActionbuttons(
              onEditPressed: () => Get.toNamed(danRoutes.editBanner, arguments: bannerModel(imageUrl: '', targetScreen: '', active: false)),
              onDeletePressed: () {},
            )

        )
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => 10;

  @override
  int get selectedRowCount => 0;




}