import 'package:flutter/material.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';

class danLoginHeader extends StatelessWidget {
  const danLoginHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image(width: 100, height: 100, image: AssetImage(danImage.darkAppLogo2),),
          SizedBox(height: danSizes.spacebtwItems,),

          Text(danTexts.loginTitle, style: Theme.of(context).textTheme.headlineMedium,),
          SizedBox(height: danSizes.sm,),

          Text(danTexts.loginSubTitle, style: Theme.of(context).textTheme.bodyMedium,),
        ],
      ),
    );
  }
}