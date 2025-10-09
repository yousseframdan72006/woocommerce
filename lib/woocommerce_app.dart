import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:new_project/core/routing/app_router.dart';
import 'package:new_project/core/routing/routes.dart';

class WoocommerceApp extends StatelessWidget {
  final AppRouter router;
  const WoocommerceApp({Key? key, required this.router}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(428, 926),
      minTextAdapt: true,
      child: MaterialApp(
        title: "Woocommerce App",
        theme: ThemeData(
          primaryColor: const Color.fromARGB(255, 31, 34, 37),
          scaffoldBackgroundColor: Colors.white,
        ),
        debugShowCheckedModeBanner: false,
        initialRoute: Routes.loginScreen,
        onGenerateRoute: router.generateRoute,
      ),
    );
  }
}
