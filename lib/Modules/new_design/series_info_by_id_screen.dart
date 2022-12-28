import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';

import '../../Models/serise_info.dart';
import '../../provider/account_provider.dart';
import '../../utils/failure.dart';

class SeriesInfoByIdScreen extends ConsumerStatefulWidget {
  String action = 'get_series_info';
  final String id;
  SeriesInfoByIdScreen({super.key, required this.id});

  @override
  _SeriesInfoByIdScreenState createState() => _SeriesInfoByIdScreenState();
}

class _SeriesInfoByIdScreenState extends ConsumerState<SeriesInfoByIdScreen> {
  late Future _fetchedData;
  late Future _fetchedDataMovie;

  Future _getContentData() async {
    //! get access to the DataProvider Class
    final dataProv = ref.read(accountProvider);
    //! call the getDataRequset method to get the data
    return await dataProv.getSeriesDataById(
        url:
            "${dataProv.userUrl}&action=${widget.action}&series_id=${widget.id}",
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
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.landscapeRight,
    //   DeviceOrientation.landscapeRight,
    // ]);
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
                          ref.watch(accountProvider).getSerisInfoModel ??
                              SerisInfoModel();

                      return ListView(
                        children: [
                          Image.network(
                            dataList.info?.cover ?? "",
                            height: 50.h,
                            width: 55.w,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          Text(dataList.info?.name ?? "")
                        ],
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
