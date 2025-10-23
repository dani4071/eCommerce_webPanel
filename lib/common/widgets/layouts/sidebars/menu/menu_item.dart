import 'package:ecommerce_admin_panel/common/widgets/layouts/sidebars/sidebar_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/link.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class danMenuItem extends StatelessWidget {
  final String route;
  final IconData icon;
  final String itemName;

  const danMenuItem({
    super.key,
    required this.route,
    required this.icon,
    required this.itemName,
  });

  @override
  Widget build(BuildContext context) {
    final menuController = Get.put(sideBarController());

    /// TODO: learn the learn the one dotted red
    return Link(
      uri: route != 'logout' ? Uri.parse(route) : null,
      builder: (_, __) => InkWell(
        onTap: () => menuController.menuOnTap(route),
        onHover: (value) => value
            ? menuController.changeHoverItem(route)
            : menuController.changeHoverItem(""),
        child: Obx(
          () => Padding(
            padding: EdgeInsets.symmetric(vertical: danSizes.xs),
            child: Container(
              decoration: BoxDecoration(
                color:
                    menuController.isHovering(route) ||
                        menuController.isActive(route)
                    ? danColors.primary
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(danSizes.cardRadiusMd),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: danSizes.lg,
                      top: danSizes.md,
                      bottom: danSizes.md,
                      right: danSizes.md,
                    ),
                    child: menuController.isActive(route)
                        ? Icon(icon, size: 22, color: danColors.white)
                        : Icon(
                            icon,
                            size: 22,
                            color: menuController.isHovering(route)
                                ? danColors.white
                                : danColors.darkGrey,
                          ),
                  ),

                  if (menuController.isHovering(route) ||
                      menuController.isActive(route))
                    Flexible(
                      child: Text(
                        itemName,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.apply(color: danColors.white),
                      ),
                    )
                  else
                    Flexible(
                      child: Text(
                        itemName,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.apply(color: danColors.black),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
