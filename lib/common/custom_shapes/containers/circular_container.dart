import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';



// class danCircularContainer extends StatelessWidget {
//   const danCircularContainer(
//       {super.key,
//         this.width,
//         this.height,
//         this.radius = danSizes.cardRadiusLg,
//         this.padding,
//         this.margin,
//         this.child,
//         this.backgroundcolor = danColors.white,
//         this.showBorder = false,
//         this.borderColor = danColors.borderPrimary
//       });
//
//   final double? width;
//   final double? height;
//   final double radius;
//   final EdgeInsetsGeometry? padding;
//   final EdgeInsetsGeometry? margin;
//   final Widget? child;
//   final Color backgroundcolor;
//   final bool showBorder;
//   final Color borderColor;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: width,
//       height: height,
//       margin: margin,
//       padding: padding,
//       decoration: BoxDecoration(
//         color: backgroundcolor,
//         borderRadius: BorderRadius.circular(radius),
//         border: showBorder ? Border.all(color: borderColor): null,
//       ),
//       child: child,
//     );
//   }
// }


class danCircularContainer extends StatelessWidget {
  const danCircularContainer({
    super.key,
    this.child,
    this.width,
    this.height,
    this.margin,
    this.showShadow = true,
    this.showBorder = false,
    this.padding = const EdgeInsets.all(danSizes.md),
    this.borderColor = danColors.borderPrimary,
    this.radius = danSizes.cardRadiusLg,
    this.backgroundColor = danColors.white,
    this.onTap,
});

  final Widget? child;
  final double radius;
  final double? width;
  final double? height;
  final bool showBorder;
  final bool showShadow;
  final Color borderColor;
  final EdgeInsets? margin;
  final EdgeInsets padding;
  final Color backgroundColor;
  final void Function()? onTap;


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        margin: margin,
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(radius),
          border: showBorder ? Border.all(color: borderColor): null,
          boxShadow: [
            if(showShadow)
              BoxShadow(
                color: danColors.lightGrey.withOpacity(0.1),
                spreadRadius: 5,
                blurRadius: 8,
                offset: Offset(0, 3),
              )
          ]
        ),
        child: child,
      ),
    );
  }
}