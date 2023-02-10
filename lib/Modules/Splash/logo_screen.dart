import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../Main/login_type.dart';

class LogoScreen extends StatefulWidget {
  static const roudName = "/SplashScreen";

  const LogoScreen({super.key});

  @override
  State<LogoScreen> createState() => _LogoScreenState();
}

class _LogoScreenState extends State<LogoScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
        const Duration(seconds: 5),
        () => Navigator.of(context).pushNamedAndRemoveUntil(
            LoginTypeScreen.roudName, (route) => false));
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
    ]);
    return SafeArea(
      child: Scaffold(
          body: Center(
        child: Image.asset(
          'assets/splashsc.png',
          width: double.infinity,
          fit: BoxFit.fill,
        ),
      )),
    );
  }
}
