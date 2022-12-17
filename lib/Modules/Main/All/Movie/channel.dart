import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:my_tv_app/Modules/Main/All/Movie/vlc_player_with_controls.dart';

class ChannelView extends StatefulWidget {
  static const roudName = "/ChannelView";
  String urlink;

  ChannelView(this.urlink, {super.key});

  @override
  State<ChannelView> createState() => _ChannelViewState();
}

class _ChannelViewState extends State<ChannelView> {
  late VlcPlayerController _videoPlayerController;

  Future<void> initializePlayer() async {}

  @override
  void initState() {
    super.initState();
    log("urlink ${widget.urlink}");
    _videoPlayerController = VlcPlayerController.network(
      widget.urlink,

      /// hwAcc: HwAcc.full,
      autoPlay: true,

      options: VlcPlayerOptions(),
    );
  }

  @override
  void dispose() async {
    super.dispose();
    await _videoPlayerController.stopRendererScanning();
  }

  final _key = GlobalKey<VlcPlayerWithControlsState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: SizedBox(
        //height: 400,
        width: MediaQuery.of(context).size.width,
        child: VlcPlayerWithControls(
          showControls: true,
          key: _key,
          controller: _videoPlayerController,
        ),
      ),
    ));
  }
}
