import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:my_tv_app/Modules/Main/MobileData/XtreamCode/vpn/vpn_list.dart';
import 'package:sizer/sizer.dart';
import 'package:group_radio_button/group_radio_button.dart';

import '../../../loding_user_chanels_screen.dart';
import '../../UsersList/Users_list.dart';

class XtreamCodeLoginScreen extends StatefulWidget {
  static const roudName = "/XtreamCodeLoginScreen";

  const XtreamCodeLoginScreen({super.key});

  @override
  State<XtreamCodeLoginScreen> createState() => _XtreamCodeLoginScreen();
}

class _XtreamCodeLoginScreen extends State<XtreamCodeLoginScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: double.infinity,
          padding: EdgeInsets.only(top: 6.h),
          child: ListView(
            children: [
              Center(child: Image.asset('assets/iptv.png')),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                child: Text(
                  'أدخل بيانات الاشتراك الخاصة بك',
                  textAlign: TextAlign.end,
                  style: TextStyle(
                      color: Colors.blue[900],
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                ),
                child: TextField(
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    hintText: 'إكتب اي اسم',
                    hintStyle: TextStyle(
                      color: Colors.blueGrey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 2.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                ),
                child: TextField(
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    hintText: '  اسم المستخدم',
                    hintStyle: TextStyle(
                      color: Colors.blueGrey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 2.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                ),
                child: TextField(
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    hintText: ' كلمة السر ',
                    hintStyle: TextStyle(
                      color: Colors.blueGrey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 2.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                ),
                child: TextField(
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    hintText: 'http://url_here.com:port',
                    hintStyle: TextStyle(
                      color: Colors.blueGrey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 2.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                ),
                child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.blue[900]),
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context)
                            .pushNamed(LodingUserChanelsScreen.roudName);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text(
                          'إضافة مستخدم',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.sp,
                          ),
                        ),
                      ),
                    )),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.blue[900]),
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context)
                            .pushNamed(UsersListScreen.roudName);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text(
                          ' قائمة المستخدمين',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.sp,
                          ),
                        ),
                      ),
                    )),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                ),
                child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.blue[900]),
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed(VpnListScreen.roudName);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text(
                          '  vpn   اتصال ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.sp,
                          ),
                        ),
                      ),
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
