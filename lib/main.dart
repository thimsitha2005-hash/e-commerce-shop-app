import 'package:device_preview/device_preview.dart';
import 'package:ecommerce_app/routes/app_routes.dart';
import 'package:ecommerce_app/services/cart_service.dart';
import 'package:ecommerce_app/services/favorite_service.dart';
import 'package:ecommerce_app/services/notification_service.dart';
import 'package:ecommerce_app/services/order_service.dart';
import 'package:ecommerce_app/services/payment_service.dart';
import 'package:ecommerce_app/views/splash_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'config/app_preference.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppPreference.init();
  await FavoriteService.instance.load();
  await CartService.instance.load();
  await OrderService.instance.load();
  await PaymentService.instance.load();
  await NotificationService.instance.load();

 runApp(
  DevicePreview(
    enabled: false,
    builder: (context) => MyApp(),
  ),
  );
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SplashPage.routeName,
      routes: appRoutes,
    );
  }
}