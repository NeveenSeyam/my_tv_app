import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:my_tv_app/Modules/Main/MobileData/XtreamCode/vpn/vpn_list.dart';
import 'package:sizer/sizer.dart';
import 'package:group_radio_button/group_radio_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oktoast/oktoast.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../provider/account_provider.dart';
import '../../../loding_user_chanels_screen.dart';
import '../../UsersList/Users_list.dart';

class XtreamCodeLoginScreen extends ConsumerStatefulWidget {
  static const roudName = "/XtreamCodeLoginScreen";

  const XtreamCodeLoginScreen({super.key});

  @override
  _XtreamCodeLoginScreenState createState() => _XtreamCodeLoginScreenState();
}

class _XtreamCodeLoginScreenState extends ConsumerState<XtreamCodeLoginScreen> {
  final nameController = TextEditingController();
  final anyNameController = TextEditingController();
  final passwordController = TextEditingController();
  final serverController = TextEditingController();
  var username = 'http://7a7a-m3u.live:8080';
  var password = 'abuelabed';
  var baseUrl = '0599509998';
  String url = '';
  late Future _fetchedData;

  Future _getContentData({userUrl}) async {
    //! get access to the DataProvider Class
    final dataProv = ref.read(accountProvider);
    //! call the getDataRequset method to get the data
    // return await dataProv.postLogin(
    // baseUrl: baseUrl,
    // username: dataProv.userdataModel?.userInfo?.username ?? "",
    // password: dataProv.userdataModel?.userInfo?.password ?? "");

    return await dataProv.postLogin(
        baseUrl: baseUrl,
        username: username,
        password: password,
        userUrl: userUrl);
  }

  @override
  void initState() {
    _fetchedData = _getContentData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 35, 24, 37),
        body: Container(
          width: double.infinity,
          padding: EdgeInsets.only(top: 3.h),
          child: ListView(
            scrollDirection: Axis.vertical,
            children: [
              Center(
                  child: Image.asset(
                'assets/iptv.png',
                width: 25.w,
              )),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                child: Text(
                  'Enter your spuscrption data',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                ),
                child: TextField(
                  controller: anyNameController,
                  textAlign: TextAlign.start,
                  decoration: InputDecoration(
                    hintText: ' Enter any name ',
                    hintStyle: const TextStyle(
                      color: Colors.white24,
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
                  controller: nameController,
                  textAlign: TextAlign.start,
                  decoration: InputDecoration(
                    hintText: '  user name ',
                    hintStyle: const TextStyle(
                      color: Colors.white24,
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
                  controller: passwordController,
                  textAlign: TextAlign.start,
                  decoration: InputDecoration(
                    hintText: ' password  ',
                    hintStyle: const TextStyle(
                      color: Colors.white24,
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
                  controller: serverController,
                  textAlign: TextAlign.start,
                  decoration: InputDecoration(
                    hintText: 'xtreem code :http://url_here.com:port',
                    hintStyle: const TextStyle(
                      color: Colors.white24,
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
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 5.w,
                    ),
                    child: Container(
                        width: 60.w,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.green),
                        child: TextButton(
                          onPressed: () {
                            if (nameController.text.isNotEmpty &&
                                passwordController.text.isNotEmpty &&
                                serverController.text.isNotEmpty) {
                              username = nameController.text;
                              password = passwordController.text;
                              baseUrl = serverController.text;
                              url =
                                  '$baseUrl/player_api.php?username=$username&password=$password';

                              _getContentData(userUrl: url).then((value) {
                                if (value == true) {
                                  if (ref
                                          .watch(accountProvider)
                                          .userdataModel
                                          ?.userInfo
                                          ?.auth ==
                                      1) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              LodingUserChanelsScreen(url)),
                                    );
                                  }
                                } else {
                                  Fluttertoast.showToast(
                                      msg: "This is not available user",
                                      toastLength: Toast.LENGTH_SHORT,
                                      gravity: ToastGravity.CENTER,
                                      timeInSecForIosWeb: 1,
                                      backgroundColor: Colors.grey,
                                      textColor: Colors.white,
                                      fontSize: 16.0);
                                }
                              });
                            } else {
                              Fluttertoast.showToast(
                                  msg: "fill all fields plz",
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.CENTER,
                                  timeInSecForIosWeb: 1,
                                  backgroundColor: Colors.grey,
                                  textColor: Colors.white,
                                  fontSize: 16.0);
                            }
                            // Navigator.of(context)
                            //     .pushNamed(LodingUserChanelsScreen.roudName);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Text(
                              ' add user ',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10.sp,
                              ),
                            ),
                          ),
                        )),
                  ),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                    child: Container(
                        width: 60.w,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.orange),
                        child: TextButton(
                          onPressed: () {
                            Navigator.of(context)
                                .pushNamed(UsersListScreen.roudName);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Text(
                              ' users screen ',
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
                        width: 60.w,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.blueAccent),
                        child: TextButton(
                          onPressed: () {
                            Navigator.of(context)
                                .pushNamed(VpnListScreen.roudName);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Text(
                              '  vpn connect ',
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
            ],
          ),
        ),
      ),
    );
  }
}
