import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../routes/routes.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';


class headerForm extends StatelessWidget {
  const headerForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        IconButton(onPressed: () => Get.back(), icon: Icon(Iconsax.arrow_left)),
        SizedBox(height: danSizes.spacebtwItems,),
        Text(danTexts.forgotPasswordTitle, style: Theme.of(context).textTheme.headlineMedium,),
        SizedBox(height: danSizes.spacebtwItems,),
        Text(danTexts.forgotPasswordSubTitle, style: Theme.of(context).textTheme.labelMedium,),
        SizedBox(height: danSizes.spacebtwsections * 2,),



        // Form
        Form(
          child: TextFormField(
            decoration: InputDecoration(labelText: danTexts.email, prefixIcon: Icon(Iconsax.direct_right),),
          ),
        ),
        SizedBox(height: danSizes.spacebtwsections,),


        /// Submit Button
        SizedBox(
          width: double.infinity,
          //child: ElevatedButton(onPressed: ()=> Get.toNamed(danRoutes.resetPassword, arguments: 'dani2@gmail.com'), child: Text(danTexts.submit)),
          child: ElevatedButton(onPressed: ()=> Get.toNamed(danRoutes.resetPassword, parameters: {'email': 'somi@gmail.com'}), child: Text(danTexts.submit)),
        ),

        SizedBox(height: danSizes.spacebtwsections * 2,),

      ],
    );
  }
}
