import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_tv_app/Modules/new_design/series_info_by_id_screen.dart';
import 'package:sizer/sizer.dart';

import '../../provider/account_provider.dart';
import '../../utils/failure.dart';

class SeriesByCateIdScreen extends ConsumerStatefulWidget {
  String action = 'get_series';
  final String id;
  SeriesByCateIdScreen({super.key, required this.id});

  @override
  _SeriesByCateIdScreenState createState() => _SeriesByCateIdScreenState();
}

class _SeriesByCateIdScreenState extends ConsumerState<SeriesByCateIdScreen> {
  late Future _fetchedData;
  late Future _fetchedDataMovie;

  Future _getContentData() async {
    //! get access to the DataProvider Class
    final dataProv = ref.read(accountProvider);
    //! call the getDataRequset method to get the data
    return await dataProv.getSiresDataByCateId(
        url:
            "${dataProv.userUrl}&action=${widget.action}&category_id=${widget.id}",
        action: widget.action);
  }

  // Future _getMoveContentData() async {
  //   //! get access to the DataProvider Class
  //   final dataProv = ref.read(accountProvider);
  //   //! call the getDataRequset method to get the data
  //   return await dataProv.getSiresDataByAction(
  //       url: "${dataProv.userUrl}&action=${widget.action}&category_id=$id",
  //       action: widget.action);
  // }

  @override
  void initState() {
    _fetchedData = _getContentData();
    //   _fetchedDataMovie = _getMoveContentData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeRight,
    ]);
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 5.h,
              child: Consumer(
                builder: (context, ref, child) => FutureBuilder(
                  //! we use the future we created in the initState to get the data
                  future: _fetchedData,
                  builder: (context, snapshot) {
                    //! if data still loading show the loader
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return SizedBox(
                        height: 70.h,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }
                    //! if there is an error show the error message
                    if (snapshot.hasError) {
                      return Center(
                        child: Text('Error: ${snapshot.error}'),
                      );
                    }

                    if (snapshot.hasData) {
                      if (snapshot.data is Failure) {
                        return Center(child: Text(snapshot.data.toString()));
                      }
                      //! we get the data form dataProvider
                      //! and  handle the null value
                      var dataList =
                          ref.watch(accountProvider).getSeriesCateIdList ?? [];
                      log("dataList ${dataList.length}");

                      return SizedBox(
                        height: 5.h,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount: dataList.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.all(0.5.w),
                              child: GestureDetector(
                                onTap: () async {
                                  final dataProv = ref.read(accountProvider);
                                  log(dataList[index].seriesId.toString());

                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (context) {
                                    return SeriesInfoByIdScreen(
                                      id: dataList[index].seriesId.toString(),
                                    );
                                  }));

                                  //! call the getDataRequset method to get the data
                                },
                                child: Container(
                                  width: 35.w,
                                  height: 5.h,
                                  decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                          255, 255, 213, 0),
                                      borderRadius: BorderRadius.circular(15)),
                                  child: Padding(
                                    padding: EdgeInsets.all(1.w),
                                    child: Container(
                                      alignment: Alignment.center,
                                      child: Text(
                                        dataList[index].name.toString(),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    }
                    return Container();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );

//   }
// }
  }
}
