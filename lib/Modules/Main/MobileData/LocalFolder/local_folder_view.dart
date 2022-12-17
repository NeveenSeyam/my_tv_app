import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:sizer/sizer.dart';

final List<String> entries = <String>['1', '2', '3', '4', '5', '6', '7', '8'];

class LocalFolderView extends StatelessWidget {
  static const roudName = "/LocalFolderView";

  const LocalFolderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'الكل ',
              style: TextStyle(color: Colors.orange, fontSize: 12.sp),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'لعب الملف المحلي',
                style: TextStyle(color: Colors.orange, fontSize: 12.sp),
              ),
            ),
          ],
          backgroundColor: Color.fromARGB(255, 255, 255, 249),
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
                        border: Border.all(color: Colors.blue)),
                    child: Padding(
                      padding: EdgeInsets.all(1.h),
                      child: Container(
                        child: ListTile(
                          title: Text(
                            '${entries[index]}فيديو  ',
                            textAlign: TextAlign.end,
                          ),
                          subtitle: Text('${entries[index]}فيديو ',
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
                  SizedBox(
                    height: 2.h,
                  )
                ],
              );
            }));
  }
}
