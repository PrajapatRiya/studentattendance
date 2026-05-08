import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studentattendance/ForgotPasswordScreen/ForgotpasswordScreen.dart';
import 'package:studentattendance/LoginScreen/Loginscreen.dart';
import 'package:studentattendance/SplashScreen/Splashscreen.dart';
import 'package:studentattendance/WelcomeScreen/WelcomeScreen.dart';
import 'package:studentattendance/bottombar/bottombar.dart';
import 'package:studentattendance/signupscreen/Signupscreen.dart';

import 'HomeScreen/Homescreen.dart';
import 'Otpscreen/Otpscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            fontFamily: 'Poppins',
          ),
          home: const Splashscreen(),
        );
      },
    );
  }
}

