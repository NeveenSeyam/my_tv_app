import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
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
    Timer(const Duration(seconds: 5),
        () => Navigator.of(context).pushNamed(HomeChannelsScreen.roudName));
  }

  @override
  Widget build(BuildContext context) {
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
