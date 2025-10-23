import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';


class danTableActionbuttons extends StatelessWidget {
  const danTableActionbuttons({
    super.key,
    this.view = false,
    this.edit = true,
    this.delete = true,
    this.onViewPressed,
    this.onEditPressed,
    this.onDeletePressed,
  });


  final bool view;

  final bool delete;

  final bool edit;


  final VoidCallback? onViewPressed;


  final VoidCallback? onEditPressed;


  final VoidCallback? onDeletePressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (view)
          IconButton(
            onPressed: onViewPressed,
            icon: Icon(Iconsax.eye, color: danColors.darkerGrey,),
          ),

        if (edit)
          IconButton(
            onPressed: onEditPressed,
            icon: Icon(Iconsax.pen_add, color: danColors.primary,),
          ),

        if(delete)
          IconButton(
            onPressed: onDeletePressed,
            icon: Icon(Iconsax.trash, color: danColors.error,),
          )
      ],
    );
  }
}
