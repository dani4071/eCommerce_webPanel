import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/dashboard/widget/order_status_graph.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/dashboard/widget/weekly_sales.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../table/data_table.dart';
import '../widget/dashboard_card.dart';


class dashboardTabletScreen extends StatelessWidget {
  const dashboardTabletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Text('Dashboard', style: Theme.of(context).textTheme.headlineLarge,),
              SizedBox(height: danSizes.spacebtwsections,),


              // Cards
              Row(
                children: [
                  Expanded(child: danDashboardCard(stats: 25, title: 'Sales total', subtitle: '\$365.6',)),
                  SizedBox(width: danSizes.spacebtwItems,),
                  Expanded(child: danDashboardCard(stats: 15, title: 'Average Order Value', subtitle: '\$25',)),
                  SizedBox(width: danSizes.spacebtwItems,),
                ],
              ),
              SizedBox(height: danSizes.spacebtwItems,),

              Row(
                children: [
                  Expanded(child: danDashboardCard(stats: 44, title: 'Total Orders', subtitle: '36',)),
                  SizedBox(width: danSizes.spacebtwItems,),
                  Expanded(child: danDashboardCard(stats: 2, title: 'Visitors', subtitle: '25,035',)),
                ],
              ),
              SizedBox(height: danSizes.spacebtwsections,),

              // Bar graph
              danWeeklySalesGraph(),
              SizedBox(height: danSizes.spacebtwsections,),


              // Order
              danCircularContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Recent Orders', style: Theme.of(context).textTheme.headlineSmall,),
                    SizedBox(height: danSizes.spacebtwItems,),
                    dashboardOrderTable(),
                  ],
                ),
              ),
              SizedBox(height: danSizes.spacebtwsections,),


              //Pie chart
              orderStatusPieChart(),

            ],
          ),
        ),
      ),
    );
  }
}
