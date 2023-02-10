import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:my_tv_app/Modules/Main/MobileData/VideoLibrary/singel_vid.dart';
import 'package:my_tv_app/Modules/Main/MobileData/VideoLibrary/videl_model.dart';
import 'package:oktoast/oktoast.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:sizer/sizer.dart';
import 'package:path_provider/path_provider.dart';
import 'package:storage_path/storage_path.dart';
import 'package:video_player/video_player.dart';

final List<String> entries = <String>['1', '2', '3', '4', '5', '6', '7', '8'];

class AllVideoScreen extends StatefulWidget {
  static const roudName = "/AllVideoScreen";

  const AllVideoScreen({super.key});

  @override
  State<AllVideoScreen> createState() => _AllVideoScreenState();
}

class _AllVideoScreenState extends State<AllVideoScreen> {
  Future? getData;
  @override
  void initState() {
    getData = getVideoPath();
    // TODO: implement initState
    super.initState();
  }

  List<Files> vedList = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color.fromARGB(255, 35, 24, 37),
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'All ',
              style: TextStyle(color: Colors.white, fontSize: 12.sp),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                ' video library  ',
                style: TextStyle(color: Colors.white, fontSize: 12.sp),
              ),
            ),
          ],
          backgroundColor: Color.fromARGB(255, 141, 108, 147),
          elevation: 0,
        ),
        body: FutureBuilder(
          future: getData,
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              return ListView.builder(
                itemCount: vedList.length ?? 0,
                itemBuilder: (BuildContext context, int index) {
                  final video = vedList[index];
                  return Column(
                    children: [
                      VideoItem(
                          url: video.path ?? "",
                          title: video.displayName ?? ""),
                      // Spacer()
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          // padding: EdgeInsets.all(10),
                          height: 0.1.h,
                          color: Colors.grey,
                        ),
                      )
                    ],
                  );
                },
              );
            } else if (snapshot.hasError) {
              return Text("${snapshot.error}");
            }
            return CircularProgressIndicator();
          },
        ));
  }

  Future<List<File>> getVideoFiles() async {
    final directory = await getExternalStorageDirectory();
    final videoExtensions = ['.mp4', '.avi', '.mkv', '.mov', '.wmv'];

    final videos = <File>[];
    final files = directory!.listSync(recursive: true);

    for (final file in files) {
      if (file is File && videoExtensions.contains(file.path.split('.').last)) {
        videos.add(file);
      }
    }
    return videos;
  }

  Future<String?> getVideoPath() async {
    String? videoPath = "";
    try {
      videoPath = await StoragePath.videoPath;
      if (videoPath == null) return null;

      var response = jsonDecode(videoPath);
      var res = response as List<dynamic>;
      List<VideoModel> videos = [];
      res.forEach((element) {
        videos.add(VideoModel.fromJson(element));
      });

      print("data data ${videos.first.files?.length}");
      print("data data ${videos.length}");

      videos.forEach((element) {
        element.files?.forEach((e) {
          vedList.add(e);
        });
      });
      print("vedList data ${vedList.length}");
    } on PlatformException {
      videoPath = 'Failed to get path';
    }
    return videoPath;
  }
}

class VideoItem extends StatefulWidget {
  final String url;
  final String title;
  const VideoItem({super.key, required this.url, required this.title});

  @override
  State<VideoItem> createState() => _VideoItemState();
}

class _VideoItemState extends State<VideoItem> {
  VideoPlayerController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(File(widget.url))
      ..initialize().then((_) {
        setState(() {}); //when your thumbnail will show.
      });
  }

  @override
  void dispose() {
    super.dispose();
    _controller?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: _controller?.value.isInitialized == true
            ? Container(
                width: 100.0,
                height: 56.0,
                child: VideoPlayer(_controller!),
              )
            : CircularProgressIndicator(),
        title: Text(
          widget.title.split('/').last,
          style: TextStyle(color: Colors.white),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => VideoApp(url: widget.url),
            ),
          );
        },
      ),
    );
  }
}
