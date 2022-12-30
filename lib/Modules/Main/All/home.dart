import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_tv_app/Modules/Channels/home_chanels_screen.dart';
import 'package:my_tv_app/Modules/Main/All/Settings/settings_screen.dart';
import 'package:my_tv_app/Modules/Main/All/multyScreen/multy_screen.dart';
import 'package:sizer/sizer.dart';

import '../../../Wedgits/CustomContainerRadious.dart';

class HomeScreen extends StatelessWidget {
  String url;
  static const roudName = "/HomeScreen";

  HomeScreen(this.url, {super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeRight,
    ]);
    return WillPopScope(
        onWillPop: () {
          SystemChrome.setPreferredOrientations([
            DeviceOrientation.portraitUp,
            DeviceOrientation.portraitUp,
          ]);

          return Future.value(true);
        },
        child: SafeArea(
          child: Scaffold(
              body: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.w),
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 50.w,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Icon(Icons.people),
                          Icon(Icons.video_camera_back),
                          Icon(Icons.person),
                          Icon(Icons.notifications),
                          Icon(Icons.lock),
                          Icon(Icons.search),
                        ],
                      ),
                    ),
                    Container(
                      width: 30.w,
                      alignment: Alignment.centerLeft,
                      child: const Text('home'),
                    ),
                    Image.asset(
                      'assets/iptv.png',
                      width: 20.w,
                      fit: BoxFit.fill,
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.all(5.w),
                    child: SizedBox(
                      width: 130.w,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  // Navigator.of(context)
                                  //     .pushNamed(HomeChannelsScreen.roudName);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            HomeChannelsScreen(
                                                "get_vod_categories")),
                                  );
                                },
                                child: CustomContainerRadious(
                                    width: 62.w,
                                    height: 22.h,
                                    gradient: const LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      colors: [
                                        Color(0xff9942B7),
                                        Color(0xff5C8AD7),
                                      ],
                                    ),
                                    child: Center(
                                        child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/movie.png',
                                          width: 100,
                                          fit: BoxFit.fill,
                                        ),
                                        SizedBox(
                                          height: 1.w,
                                        ),
                                        Text(
                                          ' افلام ',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.bold),
                                        )
                                      ],
                                    ))),
                              ),
                              GestureDetector(
                                onTap: () {
                                  // Navigator.of(context)
                                  //     .pushNamed(HomeChannelsScreen.roudName);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            HomeChannelsScreen(
                                                "get_series_categories")),
                                  );
                                },
                                child: CustomContainerRadious(
                                    width: 62.w,
                                    height: 22.h,
                                    gradient: const LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      colors: [
                                        Color(0xffC83349),
                                        Color(0xffE08B3A),
                                      ],
                                    ),
                                    child: Center(
                                        child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/series.png',
                                          width: 100,
                                          fit: BoxFit.fill,
                                        ),
                                        SizedBox(
                                          height: 1.w,
                                        ),
                                        Text(
                                          'مسلسلات ',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.bold),
                                        )
                                      ],
                                    ))),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context)
                                      .pushNamed(SettingsScreen.roudName);
                                },
                                child: CustomContainerRadious(
                                  color: const Color(0xff73AC87),
                                  child: const Center(
                                    child: Text(
                                      'الإعدادات',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context)
                                      .pushNamed(MultyScreen.roudName);
                                },
                                child: CustomContainerRadious(
                                  color: const Color(0xff73AC87),
                                  child: const Center(
                                    child: Text(
                                      'شاشة متعددة',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context)
                                      .pushNamed(SettingsScreen.roudName);
                                },
                                child: CustomContainerRadious(
                                  color: const Color(0xff73AC87),
                                  child: const Center(
                                      child: Text(
                                    'البث المباشر مع دليل البرامج التلفزيونية',
                                    style: TextStyle(color: Colors.white),
                                    textAlign: TextAlign.center,
                                  )),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 5.w),
                    child: GestureDetector(
                      onTap: () {
                        // Navigator.of(context)
                        //     .pushNamed(HomeChannelsScreen.roudName);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  HomeChannelsScreen("get_live_categories")),
                        );
                      },
                      child: CustomContainerRadious(
                        width: 65.w,
                        height: 28.h,
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xff36CD9C),
                            Color(0xff3F3DE9),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/television.png',
                                width: 120,
                                fit: BoxFit.fill,
                              ),
                              SizedBox(
                                height: 1.w,
                              ),
                              Text(
                                'تلفزيون مباشر',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: const Text('User : UserName'),
              )
            ],
          )),
        ));
  }
}
