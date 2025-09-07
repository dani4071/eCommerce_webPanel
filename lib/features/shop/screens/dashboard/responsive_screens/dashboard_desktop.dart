import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/data_table/paginated_data_table.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:iconsax/iconsax.dart';

class dashboardDesktopScreen extends StatelessWidget {
  const dashboardDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.put(DashboardController());
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(30),
        child: Center(
          child: Column(
            children: [
              TextFormField(
                controller: controller.searchTextController,
                onChanged: (query) => controller.searchQuery(query),
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Iconsax.search_normal),
                ),
              ),
              SizedBox(height: danSizes.spacebtwItems,),
              Obx(() {

                // Orders & selected Rows are Hidden => Just to update the UI => Obx => [ProductRows]
                Visibility(visible: false, child: Text(controller.filteredDataList.length.toString()),);


                return SizedBox(
                  height: 540,
                  child: danPaginatedDataTable(
                    sortAscending: controller.sortAscending.value,
                    sortColumnIndex: controller.sortColumnIndex.value,
                    columns: [
                      DataColumn2(label: Text('Column 1')),
                      DataColumn(label: Text('Column 2'), onSort: (columnIndex, ascending) => controller.sortById(columnIndex, ascending)),
                      DataColumn(label: Text('Column 3')),
                      DataColumn(label: Text('Column 4'), onSort: (columnIndex, ascending) => controller.sortById(columnIndex, ascending)),
                    ],
                    source: MyData(),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class MyData extends DataTableSource {
  final DashboardController controller = Get.put(DashboardController());

  @override
  DataRow? getRow(int index) {
    final data = controller.dataList[index];

    return DataRow2(
      onTap: () {
        print('Row ${index + 1} is clickedddddddd');
      },
      selected: controller.selectedRows[index],
      onSelectChanged: (value) =>
          controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(Text(data['Column1'] ?? '')),
        DataCell(Text(data['Column2'] ?? '')),
        DataCell(Text(data['Column3'] ?? '')),
        DataCell(Text(data['Column4'] ?? '')),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => controller.dataList.length;

  @override
  int get selectedRowCount => 0;
}

class DashboardController extends GetxController {

  var dataList = <Map<String, String>>[].obs;
  var filteredDataList = <Map<String, String>>[].obs;
  RxList<bool> selectedRows = <bool>[].obs;

  RxInt sortColumnIndex = 1.obs;
  RxBool sortAscending = true.obs;
  final searchTextController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchDummyData();
  }


  void sortById(int sortColumnIndex, bool ascending) {
    sortAscending.value = ascending;
    dataList.sort((a, b){
      if(ascending){
        return dataList[0]['column1'].toString().toLowerCase().compareTo(dataList[0]['column1'].toString().toLowerCase());
      } else {
        return dataList[0]['column1'].toString().toLowerCase().compareTo(dataList[0]['column1'].toString().toLowerCase());
      }
    });
    this.sortColumnIndex.value = sortColumnIndex;
  }

  void fetchDummyData() {
    selectedRows.assignAll(List.generate(36, (index) => false));

    dataList.addAll(
      List.generate(
        36,
        (index) => {
          'Column1': 'Data ${index + 1} - 1',
          'Column2': 'Data ${index + 1} - 2',
          'Column3': 'Data ${index + 1} - 3',
          'Column4': 'Data ${index + 1} - 4',
        },
      ),
    );
  }

  void searchQuery(String query) {
    filteredDataList.assignAll(dataList.where((item) => item['column1']!.contains(query.toLowerCase())));
  }
}
