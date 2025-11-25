import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/data_table/paginated_data_table.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/brand/brand_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/all_brands/table/table_source.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/all_categories/table/table_source.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class brandTable extends StatelessWidget {
  const brandTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(brandController());
    return Obx(() {

      Text(controller.filteredItems.length.toString());
      Text(controller.selectedRows.length.toString());

      final lgTable = controller.filteredItems.any((element) => element.brandCategories != null && element.brandCategories!.length > 2);

      // table
      return danPaginatedDataTable(
        minWidth: 700,
        tableHeight: lgTable ? 96 * 11.5 : 760,
        dataRowHeight: lgTable ? 96 : 64,
        sortAscending: controller.sortAscending.value,
        sortColumnIndex: controller.sortColumnIndex.value,
        columns: [
          DataColumn2(label: Text('Brand'),
            fixedWidth: danDeviceUtils.isMobileScreen(Get.context!) ? null : 200,
            onSort: (columnIndex, ascending) => controller.sortByName(columnIndex, ascending),
          ),
          DataColumn2(label: Text('Categories')),
          DataColumn2(label: Text('Featured'), fixedWidth: danDeviceUtils.isMobileScreen(Get.context!) ? null : 100,),
          DataColumn2(label: Text('Date'), fixedWidth: danDeviceUtils.isMobileScreen(Get.context!) ? null : 200,),
          DataColumn2(label: Text('Action'), fixedWidth: danDeviceUtils.isMobileScreen(Get.context!) ? null : 100,),
        ],
        source: brandRows(),
      );
    });
  }
}
