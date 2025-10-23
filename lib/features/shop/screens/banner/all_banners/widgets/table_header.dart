import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class danTableHeader extends StatelessWidget {
  const danTableHeader({
    super.key,
    this.onPressed,
    this.buttonText = 'ADD',
    this.searchController,
    this.searchOnChanged,
    this.showLeftWidget = true,
  });

  final Function()? onPressed;
  final String buttonText;

  final bool showLeftWidget;
  final TextEditingController? searchController;
  final Function(String)? searchOnChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: danDeviceUtils.isDesktopScreen(context) ? 3 : 1,
          child: Row(
            children: [
              showLeftWidget
                  ? SizedBox(
                      width: 200,
                      child: ElevatedButton(
                        onPressed: onPressed,
                        child: Text(buttonText),
                      ),
                    )
                  : SizedBox.shrink(),
            ],
          ),
        ),

        Expanded(
          flex: danDeviceUtils.isDesktopScreen(context) ? 2 : 1,
          child: TextFormField(
            controller: searchController,
            onChanged: searchOnChanged,
            decoration: InputDecoration(
              hintText: 'Search here...',
              prefixIcon: Icon(Iconsax.search_normal),
            ),
          ),
        ),
      ],
    );
  }
}
