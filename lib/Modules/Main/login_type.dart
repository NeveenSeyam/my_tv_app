import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_tv_app/Modules/Main/MobileData/XtreamCode/xtream_code_login_screen.dart';
import 'package:sizer/sizer.dart';

import 'LinkOrChannelsFolder/link_or_channel_folder.dart';
import 'MobileData/mobile_data_show.dart';
import 'UsersList/Users_list.dart';

class LoginTypeScreen extends StatelessWidget {
  static const roudName = "/LoginTypeScreen";

  const LoginTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitUp,
    ]);
    return Scaffold(
      body: Container(
        // alignment: Alignment.center,
        margin: EdgeInsets.all(3.w),
        child: ListView(children: [
          Image.asset('assets/iptv.png'),
          CustomButton(
            'M3U تسجيل الدخول باستخدام رابط او ملف قنوات ',
            (() async {
              Navigator.pushNamed(context, LinkOrChannelsFolder.roudName);

              // try {
              //   final response = await GetDataAPi().fetch();
              //   // log("response ${response}");
              // } catch (f) {
              //   log("response catch $f");

              //   //    UIHelper.showNotification(f.message);
              // }
            }),
          ),
          SizedBox(
            height: 3.h,
          ),
          CustomButton(
            'تحميل البيانات الخاصة بك من الجهاز',
            (() {
              Navigator.of(context).pushNamed(
                MobileDataShow.roudName,
              );
            }),
          ),
          SizedBox(
            height: 3.h,
          ),
          CustomButton(
            'XTREAM CODES API تسجيل الدخول باستخدام ',
            (() {
              Navigator.of(context).pushNamed(
                XtreamCodeLoginScreen.roudName,
              );
            }),
          ),
          SizedBox(
            height: 3.h,
          ),
          CustomButton(
            'اللعب مع دفق واحد',
            (() {
              Navigator.of(context).pushNamed(
                LoginTypeScreen.roudName,
              );
            }),
          ),
          SizedBox(
            height: 3.h,
          ),
          CustomButton(
            'قائمة المستخدمين',
            (() {
              Navigator.of(context).pushNamed(
                UsersListScreen.roudName,
              );
            }),
          ),
        ]),
      ),
    );
  }

  Container CustomButton(String text, void Function()? onPressed) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: const Color(0XFF22496B),
      ),
      padding: EdgeInsets.all(2.h),
      child: Padding(
        padding: EdgeInsets.all(2.w),
        child: TextButton(
          onPressed: onPressed,
          child: Text(
            text,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
