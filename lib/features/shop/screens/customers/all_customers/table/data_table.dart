import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/data_table/paginated_data_table.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/customer/customer_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/customers/all_customers/table/table_source.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class customerTable extends StatelessWidget {
  const customerTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(customerController());
    return Obx(() {
      Text(controller.filteredItems.length.toString());
      Text(controller.selectedRows.length.toString());

      // Table
      return danPaginatedDataTable(
        minWidth: 700,
        sortAscending: controller.sortAscending.value,
        sortColumnIndex: controller.sortColumnIndex.value,
        columns: [
          DataColumn2(label: Text('Customers'), onSort: (columnIndex, ascending) => controller.sortByName(columnIndex, ascending)),
          DataColumn2(label: Text('Email')),
          DataColumn2(label: Text('Phone Number')),
          DataColumn2(label: Text('Registered')),
          DataColumn2(label: Text('Action'), fixedWidth: 100),
        ],
        source: customerRows(),
      );
    });
  }
}
