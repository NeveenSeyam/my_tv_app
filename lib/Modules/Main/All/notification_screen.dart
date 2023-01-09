import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:sizer/sizer.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    // width: 10.w,
                    // alignment: Alignment.centerLeft,
                    child: Text(
                      ' الاشعارات ',
                      style: TextStyle(fontSize: 10.sp),
                    ),
                  ),
                  Container(
                    // width: 10.w,
                    // alignment: Alignment.centerLeft,
                    child: Text(
                      ' | ',
                      style: TextStyle(fontSize: 16.sp),
                    ),
                  ),
                  Image.asset(
                    'assets/iptv.png',
                    width: 20.w,
                    fit: BoxFit.fill,
                  ),
                ],
              ),
            ),
            Text(
              'لا يوجد بيانات حاليا ',
              style: TextStyle(fontSize: 10.sp),
            )
          ],
        ),
      ),
    );
  }
}
