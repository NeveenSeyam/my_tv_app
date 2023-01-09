import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:my_tv_app/Modules/Main/MobileData/XtreamCode/vpn/vpn_list.dart';
import 'package:sizer/sizer.dart';
import 'package:group_radio_button/group_radio_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:oktoast/oktoast.dart';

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
        body: Container(
          width: double.infinity,
          padding: EdgeInsets.only(top: 6.h),
          child: ListView(
            children: [
              Center(child: Image.asset('assets/iptv.png')),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                child: Text(
                  'أدخل بيانات الاشتراك الخاصة بك',
                  textAlign: TextAlign.end,
                  style: TextStyle(
                      color: Colors.blue[900],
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
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    hintText: 'إكتب اي اسم',
                    hintStyle: TextStyle(
                      color: Colors.blueGrey,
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
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    hintText: '  اسم المستخدم',
                    hintStyle: TextStyle(
                      color: Colors.blueGrey,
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
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    hintText: ' كلمة السر ',
                    hintStyle: TextStyle(
                      color: Colors.blueGrey,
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
                  textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    hintText: 'http://url_here.com:port',
                    hintStyle: TextStyle(
                      color: Colors.blueGrey,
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
                child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.blue[900]),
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
                          'إضافة مستخدم',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.sp,
                          ),
                        ),
                      ),
                    )),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.blue[900]),
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context)
                            .pushNamed(UsersListScreen.roudName);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text(
                          ' قائمة المستخدمين',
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
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.blue[900]),
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed(VpnListScreen.roudName);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text(
                          '  vpn   اتصال ',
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
        ),
      ),
    );
  }
}
