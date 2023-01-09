import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:group_radio_button/group_radio_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../provider/account_provider.dart';
import '../../loding_user_chanels_screen.dart';
import '../UsersList/Users_list.dart';
import 'dart:io';
import 'dart:convert';
import 'package:file_picker/file_picker.dart';

String _verticalGroupValue = "ملف";

List<String> _status = [
  "ملف",
  "رابط m3u",
];

class LinkOrChannelsFolder extends ConsumerStatefulWidget {
  static const roudName = "/LinkOrChannelsFolder";

  const LinkOrChannelsFolder({super.key});

  @override
  _LinkOrChannelsFolderState createState() => _LinkOrChannelsFolderState();
}

class _LinkOrChannelsFolderState extends ConsumerState<LinkOrChannelsFolder> {
  var linkController = TextEditingController();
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
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitUp,
    ]);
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
                'إسم الاشتراك',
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
                textAlign: TextAlign.end,
                decoration: InputDecoration(
                  hintText: 'إكتب اي اسم',
                  hintStyle: const TextStyle(
                    color: Colors.blueGrey,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
              child: Text(
                'تسجيل الدخول ',
                textAlign: TextAlign.end,
                style: TextStyle(
                    color: Colors.blue[900],
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 5.w,
              ),
              child: Column(
                children: <Widget>[
                  RadioGroup<String>.builder(
                    groupValue: _verticalGroupValue,
                    onChanged: (value) => setState(() {
                      _verticalGroupValue = value!;
                    }),
                    items: _status,
                    itemBuilder: (item) => RadioButtonBuilder(
                      item,
                      textPosition: RadioButtonTextPosition.left,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
              child: Container(
                child: _verticalGroupValue == 'رابط m3u'
                    ? TextField(
                        controller: linkController,
                        textAlign: TextAlign.end,
                        decoration: InputDecoration(
                          hintText: 'أدخل الرابط ',
                          hintStyle: TextStyle(
                              color: Colors.blueGrey, fontSize: 10.sp),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      )
                    : GestureDetector(
                        onTap: () async {
                          var path = await pickImag();
                          readFileAsLines(path ?? "");
                        },
                        child: Container(
                          padding: EdgeInsets.all(2.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Colors.grey)),
                          child: Text(
                            'حمل الملف',
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 10.sp,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
              child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.blue[900]),
                  child: TextButton(
                    onPressed: () {
                      if (linkController.text.contains('?') &&
                          linkController.text.contains('username=') &&
                          linkController.text.contains('password=')) {
                        var uri = Uri.parse(linkController.text);

                        username = uri.queryParameters['username'].toString();
                        password = uri.queryParameters['password'].toString();
                        baseUrl = uri.origin;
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
                          }
                        });

                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //       builder: (context) =>
                        //           LodingUserChanelsScreen(url)),
                        //   )
                      }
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
              padding: EdgeInsets.symmetric(
                horizontal: 5.w,
              ),
              child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.blue[900]),
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(UsersListScreen.roudName);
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
          ],
        ),
      )),
    );
  }
}

Future<String?> pickImag() async {
// Open the file picker
  FilePickerResult? result = await FilePicker.platform.pickFiles();

// If a file was picked, read its contents
  if (result != null) {
    List<PlatformFile> files = result.files;
    // Read the first file
    File file = File(files.first.path ?? "");
    // Read the file contents
    String contents = await file.readAsString();
    // Do something with the contents

    return file.path;
  }
  return null;
}

List<String> readFileAsLines(String path) {
  List<Map<String, String>> titlesAndLinks = [];
  // Open the file
  File file = File(path);

  // Read the file as a single string
  String contents = file.readAsStringSync();

  // Split the string into individual lines
  List<String> lines = LineSplitter.split(contents).toList();
  // Iterate over the lines
  for (int i = 0; i < lines.length; i++) {
    // Print the line number and the line
    // print('${i + 1}: ${lines[i]}');ر
    if (lines[i].contains('EXTINF')) {
      titlesAndLinks.add({
        'title': lines[i].split(',')[1],
        'link': lines[i + 1],
      });
    }
  }

  log("titlesAndLinks ${titlesAndLinks.length}");
  log("titlesAndLinks ${titlesAndLinks[0]['title']}");
  log("titlesAndLinks ${titlesAndLinks[0]['link']}");
  log("lines ${lines.length}");

  return lines;
}
