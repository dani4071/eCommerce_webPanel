import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../routes/routes.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';

class resetPasswordWidget extends StatelessWidget {
  const resetPasswordWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final email = Get.parameters['email'];
    return Column(
      children: [
        // Header
        IconButton(onPressed: ()=> Get.offAllNamed(danRoutes.login), icon: Icon(CupertinoIcons.clear),),
        SizedBox(height: danSizes.spacebtwItems,),


        Image(image: AssetImage(danImage.darkAppLogo), width: 300, height: 300,),
        SizedBox(height: danSizes.spacebtwItems,),


        Text(danTexts.changePasswordTitle, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center,),
        SizedBox(height: danSizes.spacebtwItems,),

        Text(email!, style: Theme.of(context).textTheme.labelLarge, textAlign: TextAlign.center,),
        SizedBox(height: danSizes.spacebtwItems,),

        Text(danTexts.changePasswordSubTitle, style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center,),
        SizedBox(height: danSizes.spacebtwsections,),


        // Buttons
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(onPressed: () => Get.offAllNamed(danRoutes.login), child: Text(danTexts.done)),
        ),
        SizedBox(height: danSizes.spacebtwItems,),
        SizedBox(
          width: double.infinity,
          child: TextButton(onPressed: (){}, child: Text(danTexts.resendEmail)),
        )

      ],
    );
  }
}



