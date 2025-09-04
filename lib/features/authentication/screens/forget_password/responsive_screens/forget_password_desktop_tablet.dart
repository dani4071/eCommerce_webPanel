import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/login_template.dart';
import 'package:flutter/material.dart';

import '../widgets/header_form.dart';


class forgetPasswordScreenDesktopTablet extends StatelessWidget {
  const forgetPasswordScreenDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return danLoginTemplate(
      child: headerForm(),
    );
  }
}

