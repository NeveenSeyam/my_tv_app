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
      DeviceOrientation.landscapeLeft,
      // DeviceOrientation.portraitUp,
    ]);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 35, 24, 37),
      body: Center(
        child: Container(
          // alignment: Alignment.center,
          margin: EdgeInsets.all(3.w),

          child: Column(
            children: [
              Image.asset(
                'assets/iptv.png',
                width: 30.w,
                height: 7.h,
              ),
              Container(
                color:
                    const Color.fromARGB(255, 208, 208, 208).withOpacity(0.4),
                width: 200.w,
                height: 35.h,
                child: ListView(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                            width: 100.w,
                            //
                            child: CustomButton(
                                'load your playList OR File  URL', () {
                              Navigator.pushNamed(
                                  context, LinkOrChannelsFolder.roudName);
                            })),
                        SizedBox(
                          height: 2.h,
                        ),
                        SizedBox(
                            width: 100.w,
                            child:
                                CustomButton('Load your data from device ', () {
                              Navigator.of(context).pushNamed(
                                MobileDataShow.roudName,
                              );
                            })),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(
                            width: 100.w,
                            child: CustomButton('login with extream codes api ',
                                () {
                              Navigator.of(context).pushNamed(
                                XtreamCodeLoginScreen.roudName,
                              );
                            })),
                        SizedBox(
                            width: 100.w,
                            child: CustomButton('play single stream ', () {
                              Navigator.of(context).pushNamed(
                                LoginTypeScreen.roudName,
                              );
                            })),
                      ],
                    ),
                    SizedBox(
                        width: 100.w,
                        child: CustomButton('list users', () {
                          Navigator.of(context).pushNamed(
                            UsersListScreen.roudName,
                          );
                        })),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Padding CustomButton(String text, void Function()? onPressed) {
    return Padding(
      padding: EdgeInsets.all(3.w),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
              border: Border.all(color: const Color.fromARGB(255, 22, 19, 23))),
          padding: EdgeInsets.all(2.h),
          child: TextButton(
            onPressed: onPressed,
            child: Text(
              text,
              style: const TextStyle(color: Color.fromARGB(255, 10, 9, 9)),
            ),
          ),
        ),
      ),
    );
  }
}
