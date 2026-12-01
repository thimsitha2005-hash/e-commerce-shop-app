import 'package:ecommerce_app/views/login_page.dart';
import 'package:ecommerce_app/views/checkout_page.dart';
import 'package:ecommerce_app/views/detail_page.dart';
import 'package:ecommerce_app/views/main_page.dart';
import 'package:ecommerce_app/views/notification_page.dart';
import 'package:ecommerce_app/views/order_success_page.dart';
import 'package:ecommerce_app/views/orders_page.dart';
import 'package:ecommerce_app/views/payment_method_page.dart';
import 'package:ecommerce_app/views/privacy_policy_page.dart';
import 'package:ecommerce_app/views/settings_page.dart';
import 'package:ecommerce_app/views/splash_page.dart';

var appRoutes={
  SplashPage.routeName : (context)=> SplashPage(),
  MainPage.routeName : (context)=> MainPage(),
  DetailPage.routeName : (context)=> DetailPage(),
  LoginPage.routeName : (context)=> LoginPage(),
  NotificationPage.routeName : (context)=> NotificationPage(),
  CheckoutPage.routeName : (context)=> CheckoutPage(),
  OrderSuccessPage.routeName : (context)=> OrderSuccessPage(),
  OrdersPage.routeName : (context)=> OrdersPage(),
  PaymentMethodPage.routeName : (context)=> PaymentMethodPage(),
  SettingsPage.routeName : (context)=> SettingsPage(),
  PrivacyPolicyPage.routeName : (context)=> PrivacyPolicyPage()

};