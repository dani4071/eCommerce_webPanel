import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/edit_category/responsive_screens/edit_category_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/edit_category/responsive_screens/edit_category_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/edit_category/responsive_screens/edit_category_tablet.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/edit_product/responsive_screens/edit_product_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/edit_product/responsive_screens/edit_product_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/edit_product/responsive_screens/edit_product_tablet.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:flutter/material.dart';


class editProductScreen extends StatelessWidget {
  const editProductScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // final product = productModel(id: '', name: '', image: '');
    final product = productModel(id: '', title: '', stock: 0, price: 0, thumbnail: '', productType: ProductType.single.toString());

    return danSiteTemplate(
      desktop: editProductDesktopScreen(product: product,),
      tablet: editProductTabletScreen(product: product),
      mobile: editProductMobileScreen(product: product,),
    );
  }
}
