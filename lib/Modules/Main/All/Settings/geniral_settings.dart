import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:sizer/sizer.dart';

class GeniralSettingScreen extends StatefulWidget {
  static const roudName = "/GeniralSettingScreen";

  const GeniralSettingScreen({super.key});

  @override
  State<GeniralSettingScreen> createState() => _GeniralSettingScreenState();
}

List<String> data = [
  "التشغيل التلقائي عند بدء التشغيل",
  "إظهار دليل البرامج التلفزيونية كاملا",
  "إظهار الترجمة",
  "صور في صور",
  "السيارات مسح ذاكرة التخزين المؤقت",
  "إظهار دليل البرامج الإلكتروني في قائمة القنوات "
];
List<String> userChecked = [];

class _GeniralSettingScreenState extends State<GeniralSettingScreen> {
  void _onSelected(bool selected, String dataName) {
    if (selected == true) {
      setState(() {
        userChecked.add(dataName);
      });
    } else {
      setState(() {
        userChecked.remove(dataName);
      });
    }
  }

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
                      'الاعدادات العامة',
                      style: TextStyle(fontSize: 10.sp),
                    ),
                    SizedBox(
                      width: 2.w,
                    ),
                    Text(
                      '|',
                      style: TextStyle(fontSize: 10.sp),
                    ),
                    Text(
                      'الاعدادات',
                      style: TextStyle(fontSize: 12.sp),
                    ),
                    SizedBox(
                      width: 2.w,
                    ),
                    Text(
                      '|',
                      style: TextStyle(fontSize: 12.sp),
                    ),
                    SizedBox(
                      width: 2.w,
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
          Padding(
            padding: EdgeInsets.all(3.w),
            child: Container(
              padding: EdgeInsets.all(10),
              width: double.infinity,
              height: 34.h,
              color: Colors.grey[300],
              child: Column(children: [
                Text(
                  'الاعدادات العامة',
                  style: TextStyle(fontSize: 12.sp),
                ),
                Expanded(
                  child: ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, i) {
                        return ListTile(
                          title: Text(
                            data[i],
                            textAlign: TextAlign.end,
                          ),
                          trailing: Checkbox(
                            value: userChecked.contains(data[i]),
                            onChanged: (val) {
                              _onSelected(val!, data[i]);
                            },
                          ),
                          //you can use checkboxlistTile too
                        );
                      }),
                )
              ]),
            ),
          ),
        ],
      ),
    ));
  }
}
