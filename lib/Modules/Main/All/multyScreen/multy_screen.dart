import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:my_tv_app/Modules/Channels/home_chanels_screen.dart';
import 'package:sizer/sizer.dart';

import 'channels_multy_screen_list.dart';

class MultyScreen extends StatefulWidget {
  static const roudName = "/MultyScreen";

  const MultyScreen({super.key});

  @override
  State<MultyScreen> createState() => _MultyScreenState();
}

class _MultyScreenState extends State<MultyScreen> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.grey[400],
      body: Padding(
        padding: EdgeInsets.all(3.h),
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.of(context).pushNamed(ChannelsMultyScreen.roudName);
              },
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                padding: EdgeInsets.all(2.h),
                width: 95.w,
                height: 15.h,
                child: Icon(
                  Icons.add_circle_outline_outlined,
                  size: 5.h,
                ),
              ),
            ),
            SizedBox(
              height: 2.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.of(context)
                        .pushNamed(ChannelsMultyScreen.roudName);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    padding: EdgeInsets.all(2.h),
                    width: 95.w,
                    height: 15.h,
                    child: Icon(
                      Icons.add_circle_outline_outlined,
                      size: 5.h,
                    ),
                  ),
                ),
                SizedBox(
                  width: 2.h,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context)
                        .pushNamed(ChannelsMultyScreen.roudName);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    padding: EdgeInsets.all(2.h),
                    width: 95.w,
                    height: 15.h,
                    child: Icon(
                      Icons.add_circle_outline_outlined,
                      size: 5.h,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ));
  }
}
