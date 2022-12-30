import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_tv_app/Models/stream.dart';

import '../Models/movie_data.dart';
import '../Models/serise_info.dart';
import '../Models/user_data.dart';
import '../Models/vod_categories.dart';
import '../api/data/User/add_user_api.dart';
import '../api/data/User/get_data_api.dart';
import '../utils/failure.dart';

final accountProvider =
    ChangeNotifierProvider<AccountProvider>((ref) => AccountProvider());

class AccountProvider with ChangeNotifier {
  String userUrl = "";
  UserData? userdataModel;
  Future postLogin({
    required String baseUrl,
    required String username,
    required String password,
    required String userUrl,
  }) async {
    try {
      final response = await AddUserApi(
        baseUrl: baseUrl,
        username: username,
        password: password,
      ).fetch();

      this.userUrl = userUrl;
      log("response $response");
      // userdataModel?.userInfo.username
      // setActiveOffers(storeOffers);
      userdataModel = UserData.fromJson(response);
      return true;
    } on Failure {
      return false;
    }
  }

  List<VodCategories> _vodCategories = [];
  //! create get method for the data object
  List<VodCategories>? get getVodCategoriesList => _vodCategories;
  void setAllMovieList(List<VodCategories> vod) {
    _vodCategories = vod;
    notifyListeners();
  }

  List<StreamingModel> _streamingModel = [];
  //! create get method for the data object
  List<StreamingModel>? get getStreamingModelList => _streamingModel;
  void setStreamingModel(List<StreamingModel> vod) {
    _streamingModel = vod;
    notifyListeners();
  }

  //------
  List<AllMovie> _allMovie = [];
  //! create get method for the data object
  List<AllMovie>? get getAllMovieist => _allMovie;
  void setMovieList(List<AllMovie> vod) {
    _allMovie = vod;
    notifyListeners();
  }

  //------
  List<AllMovie> _seriesList = [];
  //! create get method for the data object
  List<AllMovie>? get getSeriesList => _seriesList;
  void setSeriesList(List<AllMovie> vod) {
    _seriesList = vod;
    notifyListeners();
  }

  //------
  List<AllMovie> _seriesByCateIdList = [];
  //! create get method for the data object
  List<AllMovie>? get getSeriesCateIdList => _seriesByCateIdList;
  void setSeriesByCateIdList(List<AllMovie> vod) {
    _seriesByCateIdList = vod;
    notifyListeners();
  }

  Future getUserDataByAction(
      {required String url, required String action}) async {
    try {
      final response = await GetUserDataByAction(url: url).fetch();

      //userUrl = userUrl;
      log("response $response");
      // response as list dynamic to list  of VodCategories
      var data = response as List<dynamic>;
      List<VodCategories> vodCategories =
          data.map((e) => VodCategories.fromJson(e)).toList();

      setAllMovieList(vodCategories);
      // userdataModel?.userInfo.username
      // setActiveOffers(storeOffers);
      // userdataModel = UserData.fromJson(response);
      return true;
    } on Failure {
      return false;
    }
  }

  Future getStreamDataByAction(
      {required String url, required String action}) async {
    try {
      final response = await GetUserDataByAction(url: url).fetch();

      //userUrl = userUrl;
      log("response $response");
      // response as list dynamic to list  of VodCategories
      var data = response as List<dynamic>;
      List<StreamingModel> vodCategories =
          data.map((e) => StreamingModel.fromJson(e)).toList();

      setStreamingModel(vodCategories);
      // userdataModel?.userInfo.username
      // setActiveOffers(storeOffers);
      // userdataModel = UserData.fromJson(response);
      return true;
    } on Failure {
      return false;
    }
  }

  Future getMoviesDataByAction(
      {required String url, required String action}) async {
    try {
      final response = await GetUserDataByAction(url: url).fetch();

      //userUrl = userUrl;
      log("response $response");
      // response as list dynamic to list  of VodCategories
      var data = response as List<dynamic>;
      List<VodCategories> vodCategories =
          data.map((e) => VodCategories.fromJson(e)).toList();

      setAllMovieList(vodCategories);
      // userdataModel?.userInfo.username
      // setActiveOffers(storeOffers);
      // userdataModel = UserData.fromJson(response);
      return true;
    } on Failure {
      return false;
    }
  }

  Future getSiresDataByAction(
      {required String url, required String action}) async {
    try {
      final response = await GetUserDataByAction(url: url).fetch();

      //userUrl = userUrl;
      log("response $response");
      // response as list dynamic to list  of VodCategories
      var data = response as List<dynamic>;
      List<AllMovie> vodCategories =
          data.map((e) => AllMovie.fromJson(e)).toList();

      // userdataModel?.userInfo.username
      setSeriesList(vodCategories);
      // userdataModel = UserData.fromJson(response);
      return true;
    } on Failure {
      return false;
    }
  }

  Future getSiresDataByCateId(
      {required String url, required String action}) async {
    try {
      final response = await GetUserDataByAction(url: url).fetch();

      //userUrl = userUrl;
      log("response $response");
      // response as list dynamic to list  of VodCategories
      var data = response as List<dynamic>;
      List<AllMovie> vodCategories =
          data.map((e) => AllMovie.fromJson(e)).toList();

      // userdataModel?.userInfo.username
      setSeriesByCateIdList(vodCategories);
      // userdataModel = UserData.fromJson(response);
      return true;
    } on Failure {
      return false;
    }
  }

  Future getUserDataByCateg(
      {required String url, required String action}) async {
    try {
      final response = await GetUserDataByAction(url: url).fetch();

      //userUrl = userUrl;
      log("response $response");
      // response as list dynamic to list  of VodCategories
      var data = response as List<dynamic>;
      List<AllMovie> vodCategories =
          data.map((e) => AllMovie.fromJson(e)).toList();

      setMovieList(vodCategories);
      // userdataModel?.userInfo.username
      // setActiveOffers(storeOffers);
      // userdataModel = UserData.fromJson(response);
      return true;
    } on Failure {
      return false;
    }
  }

  //------
  SerisInfoModel _serisInfoModel = SerisInfoModel();
  //! create get method for the data object
  SerisInfoModel? get getSerisInfoModel => _serisInfoModel;
  void setSerisInfoModel(SerisInfoModel vod) {
    _serisInfoModel = vod;
    notifyListeners();
  }

  Future getSeriesDataById(
      {required String url, required String action}) async {
    try {
      final response = await GetUserDataByAction(url: url).fetch();

      //userUrl = userUrl;
      log("response $response");
      // response as list dynamic to list  of VodCategories
      // List<AllMovie> vodCategories =
      //     data.map((e) => AllMovie.fromJson(e)).toList();
      setSerisInfoModel(SerisInfoModel.fromJson(response));
      // setAllSeriesById(vodCategories);
      // userdataModel?.userInfo.username
      // setActiveOffers(storeOffers);
      // userdataModel = UserData.fromJson(response);
      return true;
    } on Failure {
      return false;
    }
  }
}
