import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/data_table/paginated_data_table.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/banner/banner_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/table/table_source.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class bannersTable extends StatelessWidget {
  const bannersTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(bannerController());
    return Obx(() {
      Text(controller.filteredItems.length.toString());
      Text(controller.selectedRows.length.toString());

      return danPaginatedDataTable(
        minWidth: 700,
        tableHeight: 900,
        dataRowHeight: 110,
        sortAscending: controller.sortAscending.value,
        sortColumnIndex: controller.sortColumnIndex.value,
        columns: [
          DataColumn2(label: Text('Banner')),
          DataColumn2(label: Text('Redirect Screen')),
          DataColumn2(label: Text('Active')),
          DataColumn2(label: Text('Action'), fixedWidth: 100),
        ],
        source: bannersRow(),
      );
    });
  }
}
