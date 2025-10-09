import 'package:flutter/material.dart';
import 'package:new_project/core/di/dependency_injection.dart';
import 'package:new_project/core/routing/app_router.dart';
import 'package:new_project/woocommerce_app.dart';

void main() {
  setupGetIt();
  runApp(WoocommerceApp(router: AppRouter()));
}
