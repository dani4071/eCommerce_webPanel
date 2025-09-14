import 'package:flutter/material.dart';

class danSectionHeading extends StatelessWidget {
  const danSectionHeading({
    super.key,
    this.textColor,
    required this.title,
    this.rightSideWidget,
  });


  final String title;
  final Color? textColor;
  final Widget? rightSideWidget;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall!.apply(color: textColor),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (rightSideWidget != null) rightSideWidget!,
      ],
    );
  }
}
