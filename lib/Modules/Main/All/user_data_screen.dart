import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:my_tv_app/Modules/Channels/home_chanels_screen.dart';
import 'package:sizer/sizer.dart';

class UserDataScreen extends StatelessWidget {
  const UserDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.blueGrey,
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
                      '  User Data  ',
                      style: TextStyle(fontSize: 12.sp),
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
              'No data Now ',
              style: TextStyle(fontSize: 10.sp),
            ),
            Container(
              width: 200.w,
              padding: EdgeInsets.all(5.w),
              child: Container(
                padding: EdgeInsets.all(6.w),
                height: 30.h,
                color: Colors.grey,
                child: Column(children: [
                  dataListRow(
                    'Neveen ',
                    'UserName ',
                  ),
                  dataListRow(
                    'Active',
                    'Accont Status ',
                  ),
                  dataListRow(
                    '-',
                    'Subscription expiration date',
                  ),
                  dataListRow('-', 'Do you have a trial subscription?'),
                  dataListRow(
                    '-',
                    'The number of devices currently active',
                  ),
                  dataListRow(
                    '-',
                    ' Create Acount date ',
                  ),
                  dataListRow(
                    '5',
                    ' Max device num  ',
                  ),
                ]),
              ),
            )
          ],
        ),
      ),
    );
  }

  Padding dataListRow(data1, data2) {
    return Padding(
      padding: EdgeInsets.all(0.9.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            child: Text(
              data2,
              textAlign: TextAlign.start,
            ),
            width: 80.w,
          ),
          SizedBox(
            width: 80.w,
          ),
          Container(
              width: 10.w,
              child: Text(
                data1,
                textAlign: TextAlign.center,
              )),
        ],
      ),
    );
  }
}
