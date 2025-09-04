import 'package:flutter/material.dart';
import '../../../../../common/widgets/layouts/templates/login_template.dart';
import '../widgets/login_form.dart';
import '../widgets/login_header.dart';

class loginScreenDesktopTablet extends StatelessWidget {
  const loginScreenDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return danLoginTemplate(
      child: Column(
        children: [
          // Header
          danLoginHeader(),

          // Form
          danLoginForm(),
        ],
      ),
    );
  }
}
