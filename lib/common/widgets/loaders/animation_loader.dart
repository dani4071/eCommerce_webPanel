import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class danAnimationLoaderWidget extends StatelessWidget {
  const danAnimationLoaderWidget({
    super.key,
    required this.text,
    required this.animation,
    this.showAction = false,
    this.actionText,
    this.onActionPresed,
    this.height,
    this.width,
    this.style,
  });

  final String text;
  final String animation;
  final bool showAction;
  final String? actionText;
  final double? height;
  final double? width;
  final TextStyle? style;
  final VoidCallback? onActionPresed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            animation,
            height: height ?? MediaQuery.of(context).size.height * 0.8,
            width: width ?? MediaQuery.of(context).size.height * 0.8,
          ),
          Text(
            text,
            style: style ?? Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: danSizes.defaultSpace),
          showAction
              ? SizedBox(
                  width: 250,
                  child: OutlinedButton(
                    onPressed: onActionPresed,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: danColors.dark,
                    ),
                    child: Text(
                      actionText!,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.apply(color: danColors.white),
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
class danAnimationLoaderWidget2 extends StatelessWidget {
  const danAnimationLoaderWidget2({
    super.key,
    required this.text,
    required this.animation,
    this.showAction = false,
    this.actionText,
    this.onActionPresed,
    required this.height,
    required this.width
  });

  final String text;
  final String animation;
  final bool showAction;
  final String? actionText;
  final double height;
  final double width;
  final VoidCallback? onActionPresed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            animation,
            height: height,
            width: width,
          ),
          Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: danSizes.defaultSpace),
          showAction
              ? SizedBox(
                  width: 250,
                  child: OutlinedButton(
                    onPressed: onActionPresed,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: danColors.dark,
                    ),
                    child: Text(
                      actionText!,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.apply(color: danColors.white),
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
