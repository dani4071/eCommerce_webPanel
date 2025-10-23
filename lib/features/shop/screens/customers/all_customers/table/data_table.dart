import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/data_table/paginated_data_table.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/customers/all_customers/table/table_source.dart';
import 'package:flutter/material.dart';

class customerTable extends StatelessWidget {
  const customerTable({super.key});

  @override
  Widget build(BuildContext context) {
    return danPaginatedDataTable(
      minWidth: 700,
      columns: [
        DataColumn2(label: Text('Customers')),
        DataColumn2(label: Text('Email')),
        DataColumn2(label: Text('Phone Number')),
        DataColumn2(label: Text('Registered')),
        DataColumn2(label: Text('Action'), fixedWidth: 100),
      ],
      source: customerRows(),
    );
  }
}
