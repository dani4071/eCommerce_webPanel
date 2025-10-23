import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class shippingAddress extends StatelessWidget {
  const shippingAddress({super.key});

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      padding: EdgeInsets.all(danSizes.defaultSpace),
      backgroundColor: Colors.pink,
      child: Column(
        children: [
          Text('Shipping Address', style: Theme.of(context).textTheme.headlineMedium,),
          SizedBox(height: danSizes.spacebtwsections,),


          // Meta Data
          Row(
            children: [
              SizedBox(width: 120, child: Text('Name'),),
              Text(':'),
              SizedBox(width: danSizes.spacebtwItems / 2,),
              Expanded(child: Text('Coding with T', style: Theme.of(context).textTheme.titleMedium,)),
            ],
          ),
          SizedBox(height: danSizes.spacebtwItems,),

          Row(
            children: [
              SizedBox(width: 120, child: Text('Country'),),
              Text(':'),
              SizedBox(width: danSizes.spacebtwItems / 2,),
              Expanded(child: Text('United Kingdom', style: Theme.of(context).textTheme.titleMedium,)),
            ],
          ),
          SizedBox(height: danSizes.spacebtwItems,),


          Row(
            children: [
              SizedBox(width: 120, child: Text('Phone Number'),),
              Text(':'),
              SizedBox(width: danSizes.spacebtwItems / 2,),
              Expanded(child: Text('+44-58483-32883', style: Theme.of(context).textTheme.titleMedium,)),
            ],
          ),
          SizedBox(height: danSizes.spacebtwItems,),


          Row(
            children: [
              SizedBox(width: 120, child: Text('Address'),),
              Text(':'),
              SizedBox(width: danSizes.spacebtwItems / 2,),
              Expanded(child: Text('61 Bridge Street, wington, United Kingdom', style: Theme.of(context).textTheme.titleMedium,)),
            ],
          ),

        ],
      ),
    );
  }
}
