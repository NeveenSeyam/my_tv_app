import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

class ChannelView extends StatelessWidget {
  static const roudName = "/ChannelView";

  const ChannelView({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    return Image.asset(
      'assets/jazera.png',
      fit: BoxFit.fitWidth,
    );
  }
}
