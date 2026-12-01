 import 'dart:async';
import 'package:ecommerce_app/views/main_page.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  static const routeName = '/splash';
   const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    Timer(
      Duration(seconds: 3),
        (){
         Navigator.pushReplacementNamed(context, MainPage.routeName);
        }
    );
    super.initState();
  }

   @override
   Widget build(BuildContext context) {
     return Scaffold(
       body: Center(
         child: CircularProgressIndicator(),
       ),

     );
   }
}
