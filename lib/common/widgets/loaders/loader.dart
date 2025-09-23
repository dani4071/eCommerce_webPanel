import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class danLoaderAnimation extends StatelessWidget {
  const danLoaderAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset(
        danImage.loadingAnimation,
        height: 200,
        width: 200,
      ),
    );
  }
}
