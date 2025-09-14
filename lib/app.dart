import 'package:ecommerce_admin_panel/bindings/general_bindings.dart';
import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/routes/app_routes.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // title: TTexts.appName,
      themeMode: ThemeMode.light,
      initialBinding: GeneralBindings(),
      //home: const responsiveDesignScreen(),
      theme: danAppTheme.danlightTheme,
      darkTheme: danAppTheme.dandarkTheme,
      getPages: danAppRoutes.pages,
      initialRoute: danRoutes.dashboard,
      unknownRoute: GetPage(
        name: '/Page-not-found',
        page: () => Scaffold(body: Center(child: Text("Page Not Found"))),
      ),
    );
  }
}

class responsiveDesignScreen extends StatelessWidget {
  const responsiveDesignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      desktop: desktop(),
      tablet: tablet(),
      mobile: mobile(),
    );
  }
}

class desktop extends StatelessWidget {
  const desktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: danCircularContainer(
                height: 450,
                backgroundColor: Colors.blue.withOpacity(0.2),
                child: Center(child: Text('Box 1')),
              ),
            ),
            SizedBox(width: 20),
            Expanded(
              flex: 2,
              child: danCircularContainer(
                height: 450,
                child: Column(
                  children: [
                    Expanded(
                      child: danCircularContainer(
                        height: 50,
                        backgroundColor: Colors.blue.withOpacity(0.2),
                        child: Center(child: Text('Box 1')),
                      ),
                    ),
                    SizedBox(height: 20),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: danCircularContainer(
                              backgroundColor: Colors.blue.withOpacity(0.2),
                              child: Center(child: Text('Box 1')),
                            ),
                          ),
                          SizedBox(width: 20),
                          Expanded(
                            child: danCircularContainer(
                              backgroundColor: Colors.blue.withOpacity(0.2),
                              child: Center(child: Text('Box 1')),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: danCircularContainer(
                height: 200,
                backgroundColor: Colors.blue.withOpacity(0.2),
                child: Center(child: Text('Box 1')),
              ),
            ),
            SizedBox(width: 20),
            Expanded(
              child: danCircularContainer(
                height: 200,
                backgroundColor: Colors.blue.withOpacity(0.2),
                child: Center(child: Text('Box 1')),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class tablet extends StatelessWidget {
  const tablet({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: danCircularContainer(
                height: 450,
                backgroundColor: Colors.blue.withOpacity(0.2),
                child: Center(child: Text('Box 1')),
              ),
            ),
            SizedBox(width: 20),
            Expanded(
              flex: 2,
              child: danCircularContainer(
                height: 450,
                child: Column(
                  children: [
                    Expanded(
                      child: danCircularContainer(
                        height: 50,
                        backgroundColor: Colors.blue.withOpacity(0.2),
                        child: Center(child: Text('Box 2')),
                      ),
                    ),
                    SizedBox(height: 20),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: danCircularContainer(
                              backgroundColor: Colors.blue.withOpacity(0.2),
                              child: Center(child: Text('Box 3')),
                            ),
                          ),
                          SizedBox(width: 20),
                          Expanded(
                            child: danCircularContainer(
                              backgroundColor: Colors.blue.withOpacity(0.2),
                              child: Center(child: Text('Box 4')),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 10),
        Column(
          children: [
            danCircularContainer(
              height: 190,
              width: double.infinity,
              backgroundColor: Colors.blue.withOpacity(0.2),
              child: Center(child: Text('Box 5')),
            ),
            SizedBox(height: 20),
            danCircularContainer(
              height: 190,
              width: double.infinity,
              backgroundColor: Colors.blue.withOpacity(0.2),
              child: Center(child: Text('Box 6')),
            ),
          ],
        ),
      ],
    );
  }
}

class mobile extends StatelessWidget {
  const mobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        danCircularContainer(
          height: 200,
          backgroundColor: Colors.blue.withOpacity(0.2),
          child: Center(child: Text('Box 1')),
        ),
        SizedBox(height: 20),
        danCircularContainer(
          height: 200,
          backgroundColor: Colors.blue.withOpacity(0.2),
          child: Center(child: Text('Box 2')),
        ),
        SizedBox(height: 20),
        danCircularContainer(
          height: 200,
          backgroundColor: Colors.blue.withOpacity(0.2),
          child: Center(child: Text('Box 3')),
        ),
        SizedBox(height: 20),
        danCircularContainer(
          height: 200,
          backgroundColor: Colors.blue.withOpacity(0.2),
          child: Center(child: Text('Box 4')),
        ),
        SizedBox(height: 10),
        danCircularContainer(
          height: 200,
          backgroundColor: Colors.blue.withOpacity(0.2),
          child: Center(child: Text('Box 5')),
        ),
        SizedBox(height: 20),
        danCircularContainer(
          height: 200,
          backgroundColor: Colors.blue.withOpacity(0.2),
          child: Center(child: Text('Box 6')),
        ),
      ],
    );
  }
}
