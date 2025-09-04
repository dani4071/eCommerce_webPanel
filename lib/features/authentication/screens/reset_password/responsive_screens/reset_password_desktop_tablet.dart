import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/login_template.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/constants/text_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class resetPasswordScreenDesktopTablet extends StatelessWidget {
  const resetPasswordScreenDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    /// this is gotten from the get itself, like theres a way to parse arguments in Get.toNamed, forgetPasswordScreenDesktopTablet()
    // parsed as arguments
    // final email = Get.arguments ?? '';
    // parsed as parameters(this shows in the url)
    final email = Get.parameters['email'];
    return danLoginTemplate(
      child: resetPasswordWidget(),
    );
  }
}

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
