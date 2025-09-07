import 'package:ecommerce_admin_panel/common/widgets/layouts/headers/header.dart';
import 'package:ecommerce_admin_panel/common/widgets/layouts/sidebars/siderbars.dart';
import 'package:flutter/material.dart';


class desktopLayout extends StatelessWidget {

  final Widget? body;


  const desktopLayout({super.key, this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // the side bar
          Expanded(child: danSiderBar()),

          Expanded(
            flex: 5,
            child: Column(
              children: [
                /// Header
                danHeader(),

                /// body
                Expanded(child: body ?? SizedBox()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
