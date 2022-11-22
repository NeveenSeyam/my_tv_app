import 'package:flutter/material.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:my_tv_app/Modules/Main/All/Movie/vlc_player_with_controls.dart';

class ChannelView extends StatefulWidget {
  static const roudName = "/ChannelView";

  const ChannelView({super.key});

  @override
  State<ChannelView> createState() => _ChannelViewState();
}

class _ChannelViewState extends State<ChannelView> {
  late VlcPlayerController _videoPlayerController;

  Future<void> initializePlayer() async {}

  @override
  void initState() {
    super.initState();

    _videoPlayerController = VlcPlayerController.network(
      'http://7a7a-m3u.live:8880/abuelabed/0599509998/27107',
      hwAcc: HwAcc.full,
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
        height: 400,
        child: VlcPlayerWithControls(
          key: _key,
          controller: _videoPlayerController,
        ),
      ),
    ));
  }
}
