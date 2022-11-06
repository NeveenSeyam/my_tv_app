import 'package:flutter/material.dart';
import 'package:my_tv_app/Modules/Main/MobileData/VideoLibrary/all_videu_list.dart';
import 'package:my_tv_app/Modules/Main/MobileData/mobile_data_show.dart';
import 'package:sizer/sizer.dart';
import 'Modules/Channels/home_chanels_screen.dart';
import 'Modules/Main/LinkOrChannelsFolder/link_or_channel_folder.dart';
import 'Modules/Main/MobileData/LocalFolder/local_folder_view.dart';
import 'Modules/Main/MobileData/MusicLibrary/all_music_list.dart';
import 'Modules/Main/UsersList/Users_list.dart';
import 'Modules/Main/login_type.dart';
import 'Modules/Splash/logo_screen.dart';
import 'Modules/loding_user_chanels_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
            primarySwatch: Colors.blue, canvasColor: const Color(0xfffffef4)),
        home: const LogoScreen(),
        routes: {
          LogoScreen.roudName: (cox) => const LogoScreen(),
          LoginTypeScreen.roudName: (cox) => const LoginTypeScreen(),
          MobileDataShow.roudName: (cox) => const MobileDataShow(),
          AllVideoScreen.roudName: (cox) => const AllVideoScreen(),
          LocalFolderView.roudName: (cox) => const LocalFolderView(),
          AllMusicScreen.roudName: (cox) => const AllMusicScreen(),
          HomeChannelsScreen.roudName: (cox) => const HomeChannelsScreen(),
          LinkOrChannelsFolder.roudName: (cox) => const LinkOrChannelsFolder(),
          UsersListScreen.roudName: (cox) => const UsersListScreen(),
          LodingUserChanelsScreen.roudName: (cox) =>
              const LodingUserChanelsScreen(),
        },
      );
    });
  }
}
