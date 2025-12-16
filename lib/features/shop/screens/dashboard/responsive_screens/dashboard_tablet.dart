import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/dashboard/widget/order_status_graph.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/dashboard/widget/weekly_sales.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';

import '../../../controller/dashboard/dashboard_controller.dart';
import '../table/data_table.dart';
import '../widget/dashboard_card.dart';

class dashboardTabletScreen extends StatelessWidget {
  const dashboardTabletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controllerr = Get.put(dashboardController());
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dashboard',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              SizedBox(height: danSizes.spacebtwsections),

              // Cards
              Row(
                children: [
                  Expanded(
                    child: danDashboardCard(
                      stats: 25,
                      title: 'Sales total',
                      subtitle: '\$${controllerr.allItems.fold(0.0, (previousValue, element) => previousValue + element.totalAmount).toString()}',
                      headingIcon: Iconsax.note,
                      headingIconColor: Colors.blue,
                      headingIconBgColor: Colors.blue.withOpacity(0.1),
                      context: context,
                    ),
                  ),
                  SizedBox(width: danSizes.spacebtwItems),
                  Expanded(
                    child: danDashboardCard(
                      stats: 15,
                      title: 'Average Order Value',
                      subtitle: '\$${(controllerr.orderControllerr.allItems.fold(0.0, (previousValue, element) => previousValue + element.totalAmount) / controllerr.orderControllerr.allItems.length).toStringAsFixed(2)}',
                      headingIcon: Iconsax.external_drive,
                      headingIconColor: Colors.green,
                      headingIconBgColor: Colors.green.withOpacity(0.1),
                      context: context,
                    ),
                  ),
                  SizedBox(width: danSizes.spacebtwItems),
                ],
              ),
              SizedBox(height: danSizes.spacebtwItems),

              Row(
                children: [
                  Expanded(
                    child: danDashboardCard(
                      stats: 44,
                      title: 'Total Orders',
                      subtitle: '\$${controllerr.orderControllerr.allItems.length}',
                      headingIcon: Iconsax.box,
                      headingIconColor: Colors.deepPurple,
                      headingIconBgColor: Colors.deepPurple.withOpacity(0.1),
                      context: context,
                    ),
                  ),
                  SizedBox(width: danSizes.spacebtwItems),
                  Expanded(
                    child: danDashboardCard(
                      stats: 2,
                      title: 'Visitors',
                      subtitle: controllerr.customerControllerr.allItems.length.toString(),
                      headingIcon: Iconsax.user,
                      headingIconColor: Colors.deepOrange,
                      headingIconBgColor: Colors.deepOrange.withOpacity(0.1),
                      context: context,
                    ),
                  ),
                ],
              ),
              SizedBox(height: danSizes.spacebtwsections),

              // Bar graph
              danWeeklySalesGraph(),
              SizedBox(height: danSizes.spacebtwsections),

              // Order
              danCircularContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recent Orders',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    SizedBox(height: danSizes.spacebtwItems),
                    dashboardOrderTable(),
                  ],
                ),
              ),
              SizedBox(height: danSizes.spacebtwsections),

              //Pie chart
              orderStatusPieChart(),
            ],
          ),
        ),
      ),
    );
  }
}
