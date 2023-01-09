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
                      ' معلومات المستخدم ',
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
                    'نيفين ',
                    'اسم المستخدم',
                  ),
                  dataListRow(
                    'نشط ',
                    'حاله الحساب ',
                  ),
                  dataListRow(
                    '-',
                    'تاريخ انتهاء الاشتراك ',
                  ),
                  dataListRow(
                    '-',
                    'هل الاشتراك تجريبي ',
                  ),
                  dataListRow(
                    '-',
                    'عدد الاجهزة النشطه الان',
                  ),
                  dataListRow(
                    '-',
                    'تاريخ انشاء الحساب',
                  ),
                  dataListRow(
                    '5',
                    ' عدد الاجهزة الاقصى',
                  ),
                ]),
              ),
            )
          ],
        ),
      ),
    );
  }

  Row dataListRow(data1, data2) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
            width: 10.w,
            child: Text(
              data1,
              textAlign: TextAlign.center,
            )),
        SizedBox(
          width: 60.w,
        ),
        Container(
          child: Text(
            data2,
            textAlign: TextAlign.end,
          ),
          width: 40.w,
        )
      ],
    );
  }
}
