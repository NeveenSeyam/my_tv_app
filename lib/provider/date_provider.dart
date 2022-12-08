import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../Models/data_model.dart';
import '../api/data/get_data_api.dart';
import '../utils/failure.dart';

final dataProvider =
    ChangeNotifierProvider<DataProvider>((ref) => DataProvider());

class DataProvider extends ChangeNotifier {
  //! create the data object
  ChannelData? _channelList = ChannelData();
//! create get method for the data object
  ChannelData? get getDataList => _channelList;
  void setChannelList(ChannelData channelList) {
    if (_channelList?.pagination == null) {
      _channelList = channelList;
    } else {
      _channelList?.pagination?.currentPage =
          channelList.pagination?.currentPage;

      channelList.resources?.forEach((element) {
        _channelList?.resources?.add(element);
      });
    }

    notifyListeners();
  }

  Future getDataRequset({page}) async {
    //! we create this object to set new data to the data object
    ChannelData? channelList = ChannelData();

    try {
      //! here we call the api and get the data using the Fetch method
      final response = await GetDataAPi(page: page ?? "1").fetch();
      //! use FormJson method to convert the data to the data object
      channelList = ChannelData.fromJson(response);
      log("response $response");
      //! set the new data to the data object
      setChannelList(channelList);

      return channelList;
    } on Failure catch (f) {
      log("message $f");
      return f;
    }
  }

  // Future postDataRequset({required String title, required String email}) async {
  //   //! we create this object to set new data to the data object
  //   DataModel? contentList = DataModel();

  //   try {
  //     //! here we call the api and get the data using the Fetch method
  //     final response = await AddUserApi(
  //       title: title,
  //       email: email,
  //     ).fetch();
  //     //! use FormJson method to convert the data to the data object
  //     contentList = DataModel.fromJson(response);
  //     log("response $response");
  //     //! set the new data to the data object
  //     setDataList(contentList);

  //     return contentList;
  //   } on Failure catch (f) {
  //     return f;
  //   }
  // }

}
