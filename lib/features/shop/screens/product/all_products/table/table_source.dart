import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_controller.dart';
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
  final controller = productController.instance;



  @override
  DataRow? getRow(int index) {
    final product = controller.filteredItems[index];
    return DataRow2(
      selected: controller.selectedRows[index],
      onTap: ()=> Get.toNamed(danRoutes.editProduct, arguments: product),
      onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
            Row(
              children: [
                danRoundedImage(
                  width: 50,
                  height: 50,
                  padding: danSizes.xs,
                  image: product.thumbnail,
                  imageType: ImageType.network,
                  borderRadius: danSizes.borderRadiusMd,
                  backgroundColor: danColors.primaryBackground,
                ),
                SizedBox(width: danSizes.spacebtwItems,),
                Flexible(
                  child: Text(
                    product.title,
                    style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: danColors.primary),
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              ],
            )
        ),

        DataCell(Text(controller.getProductStockTotal(product))),
        DataCell(Text(controller.getProductSoldQuantity(product))),
        DataCell(
          Row(
            children: [
              danRoundedImage(
                width: 35,
                height: 35,
                padding: danSizes.xs,
                borderRadius: danSizes.borderRadiusMd,
                backgroundColor: danColors.primaryBackground,
                imageType: product.brand != null ? ImageType.network : ImageType.asset,
                image: product.brand != null ? product.brand!.image : danImage.t2AppLogo,
              ),
              SizedBox(width: danSizes.spacebtwItems,),
              Flexible(
                child: Text(product.brand != null ? product.brand!.name : '',
                style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: danColors.primary),))
            ],
          )
        ),

        DataCell(Text("\$${controller.getProductPrice(product)}")),
        DataCell(Text(product.formattedDate)),
        DataCell(
          danTableActionbuttons(
            onEditPressed: ()=> Get.toNamed(danRoutes.editProduct, arguments: product),
            onDeletePressed: () => controller.confirmAndDeleteItem(product),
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