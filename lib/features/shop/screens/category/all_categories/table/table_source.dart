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


class categoryRows extends DataTableSource {
  @override
  DataRow? getRow(int index) {
    return DataRow2(
      cells: [
        DataCell(
          Row(
            children: [
              danRoundedImage(
                width: 50,
                height: 50,
                padding: danSizes.sm,
                image: danImage.t2AppLogo,
                imageType: ImageType.asset,
                borderRadius: danSizes.borderRadiusMd,
                backgroundColor: danColors.primaryBackground,
              ),

              SizedBox(width: danSizes.spacebtwItems,),

              Expanded(
                child: Text(
                  'Name',
                  style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: danColors.primary),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            ],
          )
        ),

        DataCell(Text('Parent')),
        DataCell(Icon(Iconsax.heart5, color: danColors.primary,)),
        DataCell(Text(DateTime.now().toString())),
        DataCell(
          danTableActionbuttons(
            onEditPressed: () => Get.toNamed(danRoutes.editCategory, arguments: 'category'),
            onDeletePressed: () {},
          )

        )
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => 5;

  @override
  int get selectedRowCount => 0;




}