import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';


class danSpacingStyle {
  static const EdgeInsetsGeometry paddingWithAppBarHeight = EdgeInsets.only(
    top: danSizes.appBarHeight,
    left: danSizes.defaultSpace,
    bottom: danSizes.defaultSpace,
    right: danSizes.defaultSpace,
  );
}