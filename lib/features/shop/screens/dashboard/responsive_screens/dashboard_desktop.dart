import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/dashboard/dashboard_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_image_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/dashboard/table/data_table.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../widget/dashboard_card.dart';
import '../widget/order_status_graph.dart';
import '../widget/weekly_sales.dart';

class dashboardDesktopScreen extends StatelessWidget {
  const dashboardDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(productImageController());
    final controllerr = Get.put(dashboardController());
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // heading
              Text(
                'Dashboard',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              ElevatedButton(
                onPressed: () => controller.selectThumbnailImage(),
                child: Text('Select Single Image'),
              ),
              SizedBox(height: danSizes.spacebtwsections),
              ElevatedButton(
                onPressed: () => controller.selectMultipleProductImages(),
                child: Text('Select Multiple Image'),
              ),
              SizedBox(height: danSizes.spacebtwsections),

              // Cards
              Row(
                children: [
                  Expanded(
                    child: Obx(
                      () => danDashboardCard(
                        headingIcon: Iconsax.note,
                        headingIconColor: Colors.blue,
                        headingIconBgColor: Colors.blue.withOpacity(0.1),
                        context: context,
                        stats: 25,
                        title: 'Sales total',
                        subtitle:
                            '\$${controllerr.allItems.fold(0.0, (previousValue, element) => previousValue + element.totalAmount).toString()}',
                      ),
                    ),
                  ),
                  SizedBox(width: danSizes.spacebtwItems),
                  Expanded(
                    child: Obx(
                      () => danDashboardCard(
                        headingIcon: Iconsax.external_drive,
                        headingIconColor: Colors.green,
                        headingIconBgColor: Colors.green.withOpacity(0.1),
                        context: context,
                        stats: 15,
                        title: 'Average Order Value',
                        subtitle:
                            '\$${(controllerr.orderControllerr.allItems.fold(0.0, (previousValue, element) => previousValue + element.totalAmount) / controllerr.orderControllerr.allItems.length).toStringAsFixed(2)}',
                      ),
                    ),
                  ),
                  SizedBox(width: danSizes.spacebtwItems),
                  Expanded(
                    child: Obx(
                      ()=> danDashboardCard(
                        headingIcon: Iconsax.box,
                        headingIconColor: Colors.deepPurple,
                        headingIconBgColor: Colors.deepPurple.withOpacity(0.1),
                        context: context,
                        stats: 44,
                        title: 'Total Orders',
                        subtitle: '\$${controllerr.orderControllerr.allItems.length}',
                      ),
                    ),
                  ),
                  SizedBox(width: danSizes.spacebtwItems),
                  Expanded(
                    child: Obx(
                      ()=> danDashboardCard(
                        headingIcon: Iconsax.user,
                        headingIconColor: Colors.deepOrange,
                        headingIconBgColor: Colors.deepOrange.withOpacity(0.1),
                        context: context,
                        stats: 2,
                        title: 'Visitors',
                        subtitle: controllerr.customerControllerr.allItems.length.toString(),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: danSizes.spacebtwsections),

              /// GRAPHS
              // Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        /// Bar chart
                        danWeeklySalesGraph(),
                        SizedBox(height: danSizes.spacebtwsections),

                        /// Order
                        danCircularContainer(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Recent Orders',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineSmall,
                              ),
                              SizedBox(height: danSizes.spacebtwItems),
                              dashboardOrderTable(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(width: danSizes.spacebtwsections),

                  ///Pie chart
                  Expanded(child: orderStatusPieChart()),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class danDashboardCard extends StatelessWidget {
//   const danDashboardCard({
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return danCircularContainer(
//       padding: EdgeInsets.all(danSizes.lg),
//       child: Column(
//
//         // Heading
//         children: [
//           danSectionHeading(title: 'Sales', textColor: danColors.textSecondary,),
//           SizedBox(height: danSizes.spacebtwsections,),
//
//
//           Row(
//             children: [
//               Text('\$256.0', style: Theme.of(context).textTheme.headlineMedium,),
//
//
//               Column(
//                 children: [
//                   Icon(Iconsax.arrow_up_3, color: danColors.success, size: danSizes.iconsm,),
//                   Text(
//                     '25%',
//                     style: Theme.of(context).textTheme.titleLarge!.apply(color: danColors.success, overflow: TextOverflow.ellipsis),
//                   ),
//
//
//                 ],
//               )
//             ],
//           ),
//
//           SizedBox(
//             width: 135,
//             child: Text(
//               'Compared to Dec 2025',
//               style: Theme.of(context).textTheme.labelMedium,
//               overflow: TextOverflow.ellipsis,
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

/// delete if not needed.
// class MyData extends DataTableSource
// {
//   final DashboardController controller = Get.put(DashboardController());
//
//   @override
//   DataRow? getRow(int index) {
//     final data = controller.dataList[index];
//
//     return DataRow2(
//       onTap: () {
//         print('Row ${index + 1} is clickedddddddd');
//       },
//       selected: controller.selectedRows[index],
//       onSelectChanged: (value) =>
//           controller.selectedRows[index] = value ?? false,
//       cells: [
//         DataCell(Text(data['Column1'] ?? '')),
//         DataCell(Text(data['Column2'] ?? '')),
//         DataCell(Text(data['Column3'] ?? '')),
//         DataCell(Text(data['Column4'] ?? '')),
//       ],
//     );
//   }
//
//   @override
//   bool get isRowCountApproximate => false;
//
//   @override
//   int get rowCount => controller.dataList.length;
//
//   @override
//   int get selectedRowCount => 0;
// }
//
// class DashboardController extends GetxController
// {
//
//   var dataList = <Map<String, String>>[].obs;
//   var filteredDataList = <Map<String, String>>[].obs;
//   RxList<bool> selectedRows = <bool>[].obs;
//
//   RxInt sortColumnIndex = 1.obs;
//   RxBool sortAscending = true.obs;
//   final searchTextController = TextEditingController();
//
//   @override
//   void onInit() {
//     super.onInit();
//     fetchDummyData();
//   }
//
//
//   void sortById(int sortColumnIndex, bool ascending) {
//     sortAscending.value = ascending;
//     dataList.sort((a, b){
//       if(ascending){
//         return dataList[0]['column1'].toString().toLowerCase().compareTo(dataList[0]['column1'].toString().toLowerCase());
//       } else {
//         return dataList[0]['column1'].toString().toLowerCase().compareTo(dataList[0]['column1'].toString().toLowerCase());
//       }
//     });
//     this.sortColumnIndex.value = sortColumnIndex;
//   }
//
//   void fetchDummyData() {
//     selectedRows.assignAll(List.generate(36, (index) => false));
//
//     dataList.addAll(
//       List.generate(
//         36,
//         (index) => {
//           'Column1': 'Data ${index + 1} - 1',
//           'Column2': 'Data ${index + 1} - 2',
//           'Column3': 'Data ${index + 1} - 3',
//           'Column4': 'Data ${index + 1} - 4',
//         },
//       ),
//     );
//   }
//
//   void searchQuery(String query) {
//     filteredDataList.assignAll(dataList.where((item) => item['column1']!.contains(query.toLowerCase())));
//   }
// }

/// same here, delete if not needed
// Center(
//   child: Column(
//     children: [
//       TextFormField(
//         controller: controller.searchTextController,
//         onChanged: (query) => controller.searchQuery(query),
//         decoration: InputDecoration(
//           hintText: 'Search',
//           prefixIcon: Icon(Iconsax.search_normal),
//         ),
//       ),
//       SizedBox(height: danSizes.spacebtwItems,),
//       Obx(() {
//
//         // Orders & selected Rows are Hidden => Just to update the UI => Obx => [ProductRows]
//         Visibility(visible: false, child: Text(controller.filteredDataList.length.toString()),);
//
//
//         return SizedBox(
//           height: 540,
//           child: danPaginatedDataTable(
//             sortAscending: controller.sortAscending.value,
//             sortColumnIndex: controller.sortColumnIndex.value,
//             columns: [
//               DataColumn2(label: Text('Column 1')),
//               DataColumn(label: Text('Column 2'), onSort: (columnIndex, ascending) => controller.sortById(columnIndex, ascending)),
//               DataColumn(label: Text('Column 3')),
//               DataColumn(label: Text('Column 4'), onSort: (columnIndex, ascending) => controller.sortById(columnIndex, ascending)),
//             ],
//             source: MyData(),
//           ),
//         );
//       }),
//     ],
//   ),
// ),
