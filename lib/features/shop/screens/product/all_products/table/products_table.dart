import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/data_table/paginated_data_table.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/table/table_source.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/all_products/table/table_source.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class productsTable extends StatelessWidget {
  const productsTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(productController());
    return Obx(() {

      // product & selected row are hideen => just to update the UI => Obx => [ProductRows]
      Text(controller.filteredItems.length.toString());
      Text(controller.filteredItems.length.toString());

      return danPaginatedDataTable(
        minWidth: 1000,
        sortColumnIndex: controller.sortColumnIndex.value,
        sortAscending: controller.sortAscending.value,
        columns: [
          DataColumn2(
            label: Text('Product'),
            fixedWidth: !danDeviceUtils.isDesktopScreen(context) ? 300 : 400,
            onSort: (columnIndex, ascending) => controller.sortByName(columnIndex, ascending),
          ),
          DataColumn2(label: Text('Stock'), onSort: (columnIndex, ascending) => controller.sortByName(columnIndex, ascending),),
          DataColumn2(label: Text('Sold'), onSort: (columnIndex, ascending) => controller.sortByName(columnIndex, ascending),),
          DataColumn2(label: Text('Brand'), onSort: (columnIndex, ascending) => controller.sortByName(columnIndex, ascending),),
          DataColumn2(label: Text('Price'), onSort: (columnIndex, ascending) => controller.sortByName(columnIndex, ascending),),
          DataColumn2(label: Text('Date')),
          DataColumn2(label: Text('Action'), fixedWidth: 100),
        ],
        source: productsRow(),
      );
    });
  }
}
