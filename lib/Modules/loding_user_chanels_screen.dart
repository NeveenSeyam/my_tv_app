import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:my_tv_app/Modules/Main/All/home.dart';
import 'package:sizer/sizer.dart';

import 'Channels/home_chanels_screen.dart';

class LodingUserChanelsScreen extends StatefulWidget {
  static const roudName = "/LodingUserChanelsScreen";

  const LodingUserChanelsScreen({super.key});

  @override
  State<LodingUserChanelsScreen> createState() => _LodingUserChanelsScreen();
}

class _LodingUserChanelsScreen extends State<LodingUserChanelsScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3),
        () => Navigator.popAndPushNamed(context, HomeScreen.roudName));
    // Navigator.of(context).pushNamedAndRemoveUntil(context,HomeScreen.roudName));
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitUp,
    ]);
    return SafeArea(
      child: Scaffold(
          body: Center(
        child: Image.asset(
          'assets/loading.png',
          width: double.infinity,
          fit: BoxFit.fill,
        ),
      )),
    );
  }
}
