import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:my_tv_app/Modules/Main/All/Settings/add_cirtification_file.dart';
import 'package:my_tv_app/Modules/Main/All/Settings/geniral_settings.dart';
import 'package:my_tv_app/Modules/Main/All/Settings/switch_device_mode.dart';
import 'package:my_tv_app/Modules/Main/All/Settings/time_style.dart';
import 'package:my_tv_app/Modules/Main/All/Settings/tv_program_guide.dart';
import 'package:sizer/sizer.dart';

class SettingsScreen extends StatelessWidget {
  static const roudName = "/SettingsScreen";

  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.w),
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 50.w,
                  child: Row(
                    children: [
                      Icon(Icons.more_vert),
                      Icon(Icons.search),
                      Text('11:13 Am أكتوبر 24,2022 ')
                    ],
                  ),
                ),
                Container(
                  width: 20.w,
                  child: Text('data'),
                  alignment: Alignment.centerLeft,
                ),
                Row(
                  children: [
                    Text(
                      'الاعدادات',
                      style: TextStyle(fontSize: 14.sp),
                    ),
                    SizedBox(
                      width: 2.w,
                    ),
                    Text(
                      '|',
                      style: TextStyle(fontSize: 18.sp),
                    ),
                    SizedBox(
                      width: 2.w,
                    ),
                    Image.asset(
                      'assets/iptv.png',
                      width: 20.w,
                      fit: BoxFit.fill,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            // alignment: AlignmentDirectional.centerEnd,
            child: Expanded(
              child: Padding(
                padding: EdgeInsets.all(5.w),
                child: GridView(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        // maxCrossAxisExtent: 160,
                        childAspectRatio: 4 / 3,
                        crossAxisSpacing: 25,
                        mainAxisSpacing: 25,
                        crossAxisCount: 3),
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context)
                              .pushNamed(TimeStyleScreen.roudName);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5.w))),
                          child: Center(
                              child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.timelapse),
                              Text('نمط عرض الوقت'),
                            ],
                          )),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context)
                              .pushNamed(TvProgramGuideScreen.roudName);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5.w))),
                          child: Center(
                              child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.book),
                              Text('دليل البرامج التلفزيونية'),
                            ],
                          )),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context)
                              .pushNamed(GeniralSettingScreen.roudName);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5.w))),
                          child: Center(
                              child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.settings),
                              Text('الاعدادات العامة'),
                            ],
                          )),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius:
                                BorderRadius.all(Radius.circular(5.w))),
                        child: Center(
                            child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.autofps_select),
                            Text('اختيار مشغل'),
                          ],
                        )),
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius:
                                BorderRadius.all(Radius.circular(5.w))),
                        child: Center(
                            child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.control_camera_outlined),
                            Text('تحكم الاهل'),
                          ],
                        )),
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius:
                                BorderRadius.all(Radius.circular(5.w))),
                        child: Center(
                            child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.screen_rotation_alt),
                            Text('شاشة متعددة'),
                          ],
                        )),
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius:
                                BorderRadius.all(Radius.circular(5.w))),
                        child: Center(
                            child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.home_max),
                            Text('إعدادات المشغل الأساسي'),
                          ],
                        )),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context)
                              .pushNamed(SwitchDeviceModeScreen.roudName);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5.w))),
                          child: Center(
                              child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.switch_access_shortcut),
                              Text('Switch Device Mode'),
                            ],
                          )),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context)
                              .pushNamed(AddCertificationFile.roudName);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5.w))),
                          child: Center(
                              child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.vpn_key),
                              Text('VPN'),
                            ],
                          )),
                        ),
                      ),
                    ]),
              ),
            ),
          ),
        ],
      ),
    ));
    // Image.asset(
    //   'assets/jazera.png',
    //   fit: BoxFit.fill,
    // );
  }
}
