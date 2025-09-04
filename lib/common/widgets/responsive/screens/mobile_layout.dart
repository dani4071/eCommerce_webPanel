import 'package:ecommerce_admin_panel/common/widgets/layouts/headers/header.dart';
import 'package:ecommerce_admin_panel/common/widgets/layouts/sidebars/siderbars.dart';
import 'package:flutter/material.dart';


class mobileLayout extends StatelessWidget {

  final Widget? body;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();
  mobileLayout({super.key, this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
        drawer: danSiderBar(),
        appBar: danHeader(scaffoldKey: scaffoldKey,),
        body: body ?? Container()
    );
  }
}
