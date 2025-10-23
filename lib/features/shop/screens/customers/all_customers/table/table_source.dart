import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/models/user_model.dart';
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


class customerRows extends DataTableSource {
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
                  // backgroundColor: danColors.primaryBackground,
                  backgroundColor: Colors.yellow,
                ),

                SizedBox(width: danSizes.spacebtwItems,),

                Expanded(
                  child: Text(
                    'Coding with dan',
                    style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: danColors.primary),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              ],
            )
        ),
        DataCell(Text('support@codingwitht.com')),
        DataCell(Text('+44-5637-285429')),
        DataCell(Text(DateTime.now().toString())),
        DataCell(
            danTableActionbuttons(
              view: true,
              edit: false,
              onViewPressed: ()=> Get.toNamed(danRoutes.customerDetails, arguments: userModel.empty(),),
              onDeletePressed: (){},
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