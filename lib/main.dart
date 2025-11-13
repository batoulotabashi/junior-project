import 'package:firstapp/app/controllers/home_controller.dart';
import 'package:firstapp/app/views/home_page.dart';
import 'package:firstapp/app/views/main_scaffold.dart';
import 'package:firstapp/signin.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
// import 'package:firstapp/signup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final HomeController ctrl = Get.put(HomeController());
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnimatedSplashScreen(
        splash: Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Color(0xFF4169E1),
            //  gradient:
            // LinearGradient(
            //   colors: [
            //     Color(0xFF4169E1),
            //     Color(0xFF000080),
            //   ],
            //   begin: Alignment.topRight,
            //   end: Alignment.bottomLeft,
            // ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(Icons.favorite_border, color: Colors.white, size: 100),
        ),
        duration: 3000,
        nextScreen: MainScaffold(),
        // Signin(),
        splashTransition: SplashTransition.fadeTransition,
        backgroundColor: Color(0xFF4169E1),
        centered: true,
        splashIconSize: 30,
      ),
      //  Signup(),
    );
  }
}
