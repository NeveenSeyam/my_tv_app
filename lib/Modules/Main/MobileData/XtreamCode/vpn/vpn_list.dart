import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:my_tv_app/Modules/Channels/home_chanels_screen.dart';
import 'package:my_tv_app/Modules/Main/MobileData/XtreamCode/vpn/vpn_sertification.dart';
import 'package:sizer/sizer.dart';

final List<String> entries = <String>['1', '2', '3', '4', '5', '6', '7', '8'];

class VpnListScreen extends StatelessWidget {
  static const roudName = "/VpnListScreen";

  const VpnListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              title: const Center(
                  child: Text(
                'VPN قائمة',
                style: TextStyle(color: Colors.deepOrange),
              )),
              leading: Icon(Icons.add, color: Colors.deepOrange),
              actions: [
                Padding(
                  padding: EdgeInsets.all(3.w),
                  child: Image.asset(
                    'assets/iptv.png',
                    width: 80,
                  ),
                ),
              ],
            ),
            body: ListView.builder(
                padding: EdgeInsets.all(2.h),
                itemCount: entries.length,
                itemBuilder: (BuildContext context, int index) {
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context)
                              .pushNamed(VpnCertificationScreen.roudName);
                        },
                        child: Container(
                          height: 10.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Colors.blue)),
                          child: Padding(
                            padding: EdgeInsets.all(1.h),
                            child: Container(
                              child: ListTile(
                                title: Text(
                                  '${entries[index]}VPN  ',
                                  textAlign: TextAlign.end,
                                ),
                                subtitle: Text('${entries[index]}Vpn ',
                                    textAlign: TextAlign.end),
                                trailing: Image.asset(
                                  'assets/rec.png',
                                  width: 20.w,
                                  height: 18.w,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 2.h,
                      )
                    ],
                  );
                })));
  }
}
