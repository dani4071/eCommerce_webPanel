import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/data_table/paginated_data_table.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/table/table_source.dart';
import 'package:flutter/material.dart';

class bannersTable extends StatelessWidget {
  const bannersTable({super.key});

  @override
  Widget build(BuildContext context) {
    return danPaginatedDataTable(
      minWidth: 700,
      // minWidth: 600,
      // tableHeight: 800,
      // dataRowHeight: 100,
      columns: [
        DataColumn2(label: Text('Banner')),
        DataColumn2(label: Text('Redirect Screen')),
        DataColumn2(label: Text('Active')),
        DataColumn2(label: Text('Action'), fixedWidth: 100),
      ],
      source: bannersRow(),
    );
  }
}
