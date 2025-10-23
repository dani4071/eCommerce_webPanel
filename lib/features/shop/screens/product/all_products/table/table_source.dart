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
import '../../../../models/product_model.dart';


class productsRow extends DataTableSource {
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
                  padding: danSizes.xs,
                  image: danImage.t2AppLogo,
                  imageType: ImageType.asset,
                  borderRadius: danSizes.borderRadiusMd,
                  backgroundColor: danColors.primaryBackground,
                ),
                SizedBox(width: danSizes.spacebtwItems,),
                Flexible(
                  child: Text(
                    'Product Title',
                    style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: danColors.primary),
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              ],
            )
        ),

        DataCell(Text('256')),
        DataCell(
          Row(
            children: [
              danRoundedImage(
                width: 35,
                height: 35,
                padding: danSizes.xs,
                image: danImage.t2AppLogo,
                imageType: ImageType.asset,
                borderRadius: danSizes.borderRadiusMd,
                backgroundColor: danColors.primaryBackground,
              ),
              SizedBox(width: danSizes.spacebtwItems,),
              Flexible(child: Text('Nike', style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: danColors.primary),))
            ],
          )
        ),

        DataCell(Text("\$99.9")),
        DataCell(Text(DateTime.now().toString())),

        DataCell(
          danTableActionbuttons(
            onEditPressed: ()=> Get.toNamed(danRoutes.editProducts, arguments: productModel.empty()),
            onDeletePressed: () {},
          )
        )

      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => 100;

  @override
  int get selectedRowCount => 0;
}