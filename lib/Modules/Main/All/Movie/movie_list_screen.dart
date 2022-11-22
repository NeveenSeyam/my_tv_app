import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:sizer/sizer.dart';

import '../../login_type.dart';
import '../Settings/settings_screen.dart';
import 'channel.dart';

class MovieListScreen extends StatefulWidget {
  static const roudName = "/MovieListScreen";

  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

int _value = 0;
bool nameVisible = true;

class _MovieListScreenState extends State<MovieListScreen> {
  void _showdropDownMenu(value) {
    setState(() {
      _value = value;
      value == 1
          ? nameVisible = !nameVisible
          : value == 2
              ? showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text(
                        "تأكيد التحديث",
                        textAlign: TextAlign.end,
                      ),
                      content: const Text(
                        "هل انت متأكد انك تريد تحديث القنوات",
                        textAlign: TextAlign.end,
                      ),
                      actions: <Widget>[
                        Container(
                          color: Colors.red[200],
                          child: TextButton(
                            child: const Text(
                              "تراجع",
                              style: TextStyle(color: Colors.white),
                            ),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ),
                        Container(
                          color: Colors.green,
                          child: TextButton(
                            child: const Text(
                              "تحديث",
                              style: TextStyle(color: Colors.white),
                            ),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ),
                      ],
                    );
                  },
                )
              : value == 3
                  ? showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text(
                            "نمط الترتيب  ",
                            textAlign: TextAlign.end,
                          ),
                          content: SizedBox(
                            width: 50.w,
                            height: 40.h,
                            child: ListView(
                              shrinkWrap: false,
                              children: <Widget>[
                                for (int i = 1; i <= 5; i++)
                                  ListTile(
                                    title: Text(
                                      'Radio $i',
                                      style: Theme.of(context)
                                          .textTheme
                                          .subtitle1
                                          ?.copyWith(
                                              color: i == 4
                                                  ? Colors.black38
                                                  : Colors.brown),
                                    ),
                                    leading: Radio(
                                      value: i,
                                      groupValue: _value,
                                      onChanged: (value) {},
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          actions: <Widget>[
                            Container(
                              color: Colors.red[200],
                              child: TextButton(
                                child: Text(
                                  "تراجع",
                                  style: TextStyle(color: Colors.white),
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                            ),
                            Container(
                              color: Colors.green,
                              child: TextButton(
                                child: Text(
                                  "تحديث",
                                  style: TextStyle(color: Colors.white),
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                            ),
                          ],
                        );
                      },
                    )
                  : _value == 4
                      ? Navigator.pushNamed(context, SettingsScreen.roudName)
                      : _value == 5
                          ? Navigator.of(context).pushNamedAndRemoveUntil(
                              LoginTypeScreen.roudName,
                              (Route<dynamic> route) => false)
                          : _value = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Padding(
        padding: EdgeInsets.all(3.w),
        child: Column(
          children: [
            Container(
              // width: 220,
              // height: 50.h,
              // padding: EdgeInsets.all(3.w),
              child: Column(
                children: [
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.w),
                    alignment: Alignment.centerLeft,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Icon(Icons.arrow_back_sharp)),
                              SizedBox(
                                width: 2.w,
                              ),
                              // IconButton(
                              //     icon: Icon(Icons.more_vert),
                              //     onPressed: () {}),
                              DropdownButton(
                                value: _value,
                                items: const <DropdownMenuItem<int>>[
                                  DropdownMenuItem(
                                    value: 0,
                                    child: Text('   '),
                                  ),
                                  DropdownMenuItem(
                                    value: 1,
                                    child: Text('الصفحة الرئيسية',
                                        textAlign: TextAlign.end),
                                  ),
                                  DropdownMenuItem(
                                    value: 2,
                                    child: Text(
                                      ' تحديث القنوات والأفلام والمسلسلات  ',
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                  DropdownMenuItem(
                                    value: 3,
                                    child: Text('الترتيب',
                                        textAlign: TextAlign.start),
                                  ),
                                  DropdownMenuItem(
                                    value: 4,
                                    child: Text('الإعدادات',
                                        textAlign: TextAlign.end),
                                  ),
                                  DropdownMenuItem(
                                    value: 5,
                                    child: Text('تسجيل خروج',
                                        textAlign: TextAlign.end),
                                  ),
                                ],
                                icon: const Icon(Icons.more_vert),

                                onChanged: (value) {
                                  _showdropDownMenu(value);
                                },
                                // onChanged: (int value) {
                                //   _showdropDown(value);
                                // },
                              ),
                            ],
                          ),
                        ),
                        Center(
                          child: Container(
                            child: const Text('data'),
                            alignment: Alignment.centerLeft,
                          ),
                        ),
                        Row(
                          children: [
                            SizedBox(
                              width: 4.w,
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
                ],
              ),
            ),
            Row(
              children: [
                Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 0.5.h, horizontal: 2.w),
                  child: Container(
                    width: 130.w,
                    color: Colors.grey[100],
                    child: Column(children: [
                      Container(
                          color: Colors.amber,
                          width: double.infinity,
                          height: 5.h,
                          child: Text(
                            'تلفزيون مباشر',
                            textAlign: TextAlign.center,
                            style:
                                TextStyle(color: Colors.black, fontSize: 12.sp),
                          )),
                      SizedBox(
                        height: 2.h,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pushNamed(ChannelView.roudName);
                        },
                        child: Container(
                          width: double.infinity,
                          height: 25.h,
                          color: Colors.blue,
                          child: Image.asset(
                            'assets/jazera.png',
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
                SizedBox(
                  width: 70.w,
                  height: 32.h,
                  child: Container(
                    color: const Color.fromARGB(255, 253, 236, 220),
                    child: Column(children: [
                      Container(
                          color: Colors.amber,
                          height: 4.h,
                          child: const ListTile(
                            leading: Icon(Icons.skip_previous),
                            title: Center(child: Text('الكل')),
                            trailing: Icon(Icons.skip_next),
                          )),
                      Expanded(
                        child: ListView.builder(
                            itemCount: 200,
                            itemBuilder: (BuildContext context, int index) {
                              return ListTile(
                                // leading: const Icon(Icons.list),
                                trailing: Container(
                                  width: 30.w,
                                  child: Row(
                                    children: [
                                      Text(
                                        'لا يوجد برنامج',
                                        style: TextStyle(fontSize: 8.sp),
                                      ),
                                      SizedBox(
                                        width: 1.w,
                                      ),
                                      Image.asset(
                                        'assets/logoo.png',
                                        width: 9.w,
                                      ),
                                      SizedBox(
                                        width: 1.w,
                                      ),
                                      Text(
                                        "$index",
                                        style: const TextStyle(
                                            color: Colors.green, fontSize: 15),
                                      ),
                                    ],
                                  ),
                                ),
                                title: Text("List item $index"),
                                leading: const Icon(
                                  Icons.favorite,
                                  color: Colors.white,
                                ),
                              );
                            }),
                      ),
                    ]),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ));
  }
}
