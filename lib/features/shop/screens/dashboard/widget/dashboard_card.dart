import 'package:ecommerce_admin_panel/common/widgets/icons/dan_circular_icon.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/custom_shapes/containers/circular_container.dart';
import '../../../../../common/widgets/section_heading/section_heading.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class danDashboardCard extends StatelessWidget {

  final String title, subtitle;
  final IconData icon, headingIcon;
  final Color color;
  final int stats;
  final void Function()? onTap;
  final BuildContext context;
  final Color headingIconColor, headingIconBgColor;


  const danDashboardCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.stats,
    this.icon = Iconsax.arrow_up_3,
    this.color = danColors.success,
    this.onTap,
    required this.context,
    required this.headingIcon,
    required this.headingIconColor,
    required this.headingIconBgColor,
  });

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      padding: EdgeInsets.all(danSizes.lg),
      child: Column(
        // Heading
        children: [
          Row(
            children: [
              danCircularIcon(
                iconn: headingIcon,
                backGroundColor: headingIconBgColor,
                color: headingIconColor,
                size: danSizes.md,
              ),
              SizedBox(height: danSizes.spacebtwItems),
              danSectionHeading(title: title, textColor: danColors.textSecondary),
            ],
          ),
          SizedBox(height: danSizes.spacebtwsections),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                subtitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              Column(
                children: [
                  Icon(
                    icon,
                    color: danColors.success,
                    size: danSizes.iconsm,
                  ),
                  Text(
                    '$stats%',
                    style: Theme.of(context).textTheme.titleLarge!.apply(
                      color: danColors.success,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(
            width: 135,
            child: Text(
              'Compared to Dec 2025',
              style: Theme.of(context).textTheme.labelMedium,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
