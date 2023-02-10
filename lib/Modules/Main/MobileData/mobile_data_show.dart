import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:my_tv_app/Modules/Channels/home_chanels_screen.dart';
import 'package:sizer/sizer.dart';

import '../login_type.dart';
import 'LocalFolder/local_folder_view.dart';
import 'MusicLibrary/all_music_list.dart';
import 'VideoLibrary/all_videu_list.dart';

class MobileDataShow extends StatelessWidget {
  static const roudName = "/MobileDataShow";

  const MobileDataShow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 35, 24, 37),
      body: Column(
        children: [
          Image.asset(
            'assets/iptv.png',
            height: 7.h,
            width: 30.w,
          ),
          Expanded(
            child: Container(
              color: Color.fromARGB(255, 208, 208, 208).withOpacity(0.4),
              height: 20.h,
              // alignment: Alignment.center,
              margin: EdgeInsets.all(4.w),
              child: ListView(children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      width: 100.w,
                      height: 7.h,
                      child: CustomButton(
                        ' video library ',
                        (() {
                          Navigator.of(context).pushNamed(
                            AllVideoScreen.roudName,
                          );
                        }),
                        Colors.orange.withOpacity(0.7),
                      ),
                    ),
                    Container(
                      width: 100.w,
                      height: 7.h,
                      child: CustomButton(
                        ' music laibrary ',
                        (() {
                          Navigator.of(context)
                              .pushNamed(AllMusicScreen.roudName);
                        }),
                        Colors.green.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 3.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 7.h,
                      width: 100.w,
                      child: CustomButton(
                        'run local folder',
                        (() {
                          Navigator.of(context)
                              .pushNamed(LocalFolderView.roudName);
                        }),
                        Colors.purple.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Container CustomButton(
      String text, void Function()? onPressed, Color? color) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: color ?? Colors.orange.withOpacity(0.7),
      ),
      padding: EdgeInsets.all(1.h),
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
