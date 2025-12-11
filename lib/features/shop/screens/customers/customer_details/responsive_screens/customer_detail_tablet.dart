import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/features/shop/models/user_model.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../../../../../../data/model/user_model.dart';
import '../widgets/customer_info.dart';
import '../widgets/customer_orders.dart';
import '../widgets/shipping_address.dart';

class customerDetailsTabletScreen extends StatelessWidget {
  const customerDetailsTabletScreen({super.key, required this.customer});

  final UserModel customer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BreadCrumbs
              danBreadCrumbsWithHeading(
                returnToPreviousScreen: true,
                heading: 'Nsofor Daniel',
                breadcrumbItems: [danRoutes.customers, 'Details'],
              ),
              SizedBox(height: danSizes.spacebtwsections,),


              // Body
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // left Side customer information
                  Expanded(
                    child: Column(
                      children: [
                        // Customer info
                        customerInfo(customer: customer),
                        SizedBox(height: danSizes.spacebtwsections,),


                        // Shipping Address
                        shippingAddress(),
                      ],
                    ),
                  ),

                  SizedBox(width: danSizes.spacebtwsections,),

                  // Right Side Customer Orders
                  Expanded(flex: 2, child: customerOrders(),),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
