import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:my_tv_app/Modules/Main/All/home.dart';
import 'package:my_tv_app/Modules/Main/login_type.dart';
import 'package:sizer/sizer.dart';

import '../../Channels/home_chanels_screen.dart';

final List<String> entries = <String>['1', '2', '3', '4', '5', '6', '7', '8'];

class UsersListScreen extends StatelessWidget {
  static const roudName = "/UsersListScreen";

  const UsersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color.fromARGB(255, 35, 24, 37),
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 133, 108, 137),
          leading: Padding(
            padding: const EdgeInsets.all(10.0),
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pushNamed(LoginTypeScreen.roudName);
              },
              child: Center(
                child: Text(
                  '+',
                  style: TextStyle(color: Colors.white, fontSize: 15.sp),
                ),
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'users list',
                style: TextStyle(color: Colors.white, fontSize: 12.sp),
              ),
            ),
          ],
          // backgroundColor: Color.fromARGB(255, 255, 255, 249),
          elevation: 0,
        ),
        body: ListView.builder(
            padding: EdgeInsets.all(2.h),
            itemCount: entries.length,
            itemBuilder: (BuildContext context, int index) {
              return Column(
                children: [
                  Container(
                    height: 10.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.black)),
                    child: Padding(
                      padding: EdgeInsets.all(1.h),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HomeChannelsScreen('')),
                          );
                        },
                        child: ListTile(
                          title: Text('username  ${entries[index]} ',
                              textAlign: TextAlign.start,
                              style: TextStyle(color: Colors.white)),
                          subtitle: Text(
                            'link  ${entries[index]}          ',
                            style: TextStyle(color: Colors.white),
                            textAlign: TextAlign.start,
                          ),
                          leading: Image.asset(
                            'assets/rec.png',
                            width: 20.w,
                            height: 30.w,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 1.h,
                  )
                ],
              );
            }));
  }
}
