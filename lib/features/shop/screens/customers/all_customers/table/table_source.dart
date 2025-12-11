import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/customer/customer_controller.dart';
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

import '../../../../../../data/model/user_model.dart';


class customerRows extends DataTableSource {

  final controller = customerController.instance;

  @override
  DataRow? getRow(int index) {
    final customer = controller.filteredItems[index];
    return DataRow2(
      onTap: () => Get.toNamed(danRoutes.customerDetails, arguments: customer, parameters: {'customerId': customer.id ?? ''}),
      selected: controller.selectedRows[index],
      onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
            Row(
              children: [
                danRoundedImage(
                  width: 50,
                  height: 50,
                  padding: danSizes.sm,
                  image: customer.profilePicture,
                  imageType: ImageType.network,
                  borderRadius: danSizes.borderRadiusMd,
                  // backgroundColor: danColors.primaryBackground,
                  backgroundColor: Colors.yellow,
                ),

                SizedBox(width: danSizes.spacebtwItems,),

                Expanded(
                  child: Text(
                    customer.fullName,
                    style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: danColors.primary),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              ],
            )
        ),
        DataCell(Text(customer.email)),
        DataCell(Text(customer.phoneNumber)),
        DataCell(Text(customer.createAt == null ? '' : customer.formattedDate)),
        DataCell(
            danTableActionbuttons(
              view: true,
              edit: false,
              onViewPressed: ()=> Get.toNamed(danRoutes.customerDetails, arguments: customer,),
              onDeletePressed: () => controller.confirmAndDeleteItem(customer),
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