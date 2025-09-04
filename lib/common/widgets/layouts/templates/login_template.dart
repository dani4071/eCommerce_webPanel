import 'package:flutter/material.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/spacing_style.dart';

class danLoginTemplate extends StatelessWidget {

  final Widget child;

  const danLoginTemplate({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 550,
        child: SingleChildScrollView(
          child: Container(
            padding: danSpacingStyle.paddingWithAppBarHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(danSizes.cardRadiusLg),
              // color: danHelperFunction.isDarkMode(context) ? Colors.black : danColors.white,
              color: Colors.yellow,
            ),
            child: child
          ),
        ),
      ),
    );
  }
}
