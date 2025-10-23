import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../table/data_table.dart';


class customerOrders extends StatelessWidget {
  const customerOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      padding: EdgeInsets.all(danSizes.defaultSpace),
      backgroundColor: Colors.orange,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Orders', style: Theme.of(context).textTheme.headlineMedium,),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: 'Total Spent '),
                    TextSpan(text: '\$500.45', style: Theme.of(context).textTheme.bodyLarge!.apply(color: danColors.primary)),
                    TextSpan(text: ' on ${5} Orders', style: Theme.of(context).textTheme.bodyLarge),
                  ]
                )
              ),
            ],
          ),


          SizedBox(height: danSizes.spacebtwItems,),
          TextFormField(
            onChanged: (query) {},
            decoration: InputDecoration(
              hintText: 'Search Orders',
              prefixIcon: Icon(Iconsax.search_normal),
            ),
          ),
          SizedBox(height: danSizes.spacebtwsections,),
          customerOrderTable(),
        ],
      ),
    );
  }
}
