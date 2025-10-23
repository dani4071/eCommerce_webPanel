import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';


class productBottomNavigationButtons extends StatelessWidget {
  const productBottomNavigationButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      child: Row(
        children: [
          // Discard button
          OutlinedButton(onPressed: (){}, child: Text('Discard')),
          SizedBox(width: danSizes.spacebtwItems / 2,),


          // save change buttons
          SizedBox(width: 160, child: ElevatedButton(onPressed: (){}, child: Text('Save Changes')),)

        ],
      ),
    );
  }
}
