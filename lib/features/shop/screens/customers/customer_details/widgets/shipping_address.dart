import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/loader.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/customer/customer_details_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/address_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class shippingAddress extends StatelessWidget {
  const shippingAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = customerDetailsController.instance;
    controller.getCustomerAddress();

    return Obx(
      () {

        if (controller.addressLoading.value) return danLoaderAnimation();

        addressModel selectedAddress = addressModel.empty();
        if(controller.customer.value.address != null){
          if(controller.customer.value.address!.isNotEmpty) {
            selectedAddress = controller.customer.value.address!.where((element) => element.selectedAddress).single;
          }
        }

        return danCircularContainer(
        padding: EdgeInsets.all(danSizes.defaultSpace),
        backgroundColor: Colors.pink,
        child: Column(
          children: [
            Text('Address', style: Theme.of(context).textTheme.headlineMedium,),
            SizedBox(height: danSizes.spacebtwsections,),


            // Meta Data
            Row(
              children: [
                SizedBox(width: 120, child: Text('Name'),),
                Text(':'),
                SizedBox(width: danSizes.spacebtwItems / 2,),
                Expanded(child: Text(selectedAddress.name, style: Theme.of(context).textTheme.titleMedium,)),
              ],
            ),
            SizedBox(height: danSizes.spacebtwItems,),

            Row(
              children: [
                SizedBox(width: 120, child: Text('Country'),),
                Text(':'),
                SizedBox(width: danSizes.spacebtwItems / 2,),
                Expanded(child: Text(selectedAddress.country, style: Theme.of(context).textTheme.titleMedium,)),
              ],
            ),
            SizedBox(height: danSizes.spacebtwItems,),


            Row(
              children: [
                SizedBox(width: 120, child: Text('Phone Number'),),
                Text(':'),
                SizedBox(width: danSizes.spacebtwItems / 2,),
                Expanded(child: Text(selectedAddress.phoneNumber, style: Theme.of(context).textTheme.titleMedium,)),
              ],
            ),
            SizedBox(height: danSizes.spacebtwItems,),


            Row(
              children: [
                SizedBox(width: 120, child: Text('Address'),),
                Text(':'),
                SizedBox(width: danSizes.spacebtwItems / 2,),
                Expanded(child: Text(selectedAddress.id.isNotEmpty ? selectedAddress.toString() : '', style: Theme.of(context).textTheme.titleMedium,)),
              ],
            ),

          ],
        ),
      );}
    );
  }
}
