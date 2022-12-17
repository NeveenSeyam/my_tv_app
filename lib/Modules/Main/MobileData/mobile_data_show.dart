import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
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
      // appBar: AppBar(
      //   title: const Center(
      //     child: Text(
      //       'MyTv',
      //       style: TextStyle(color: Colors.orange),
      //     ),
      //   ),
      //   backgroundColor: const Color.fromARGB(255, 249, 249, 239),
      //   elevation: 0,
      // ),

      body: Container(
        // alignment: Alignment.center,
        margin: EdgeInsets.all(3.w),
        child: ListView(children: [
          Image.asset('assets/iptv.png'),
          CustomButton(
            'مكتبة الفيديو',
            (() {
              Navigator.of(context).pushNamed(
                AllVideoScreen.roudName,
              );
            }),
          ),
          SizedBox(
            height: 3.h,
          ),
          CustomButton(
            'مكتبة الموسيقى',
            (() {
              Navigator.of(context).pushNamed(AllMusicScreen.roudName);
            }),
          ),
          SizedBox(
            height: 3.h,
          ),
          CustomButton(
            'لعب الملف المحلي',
            (() {
              Navigator.of(context).pushNamed(LocalFolderView.roudName);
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
        color: Color(0XFF22496B),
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
