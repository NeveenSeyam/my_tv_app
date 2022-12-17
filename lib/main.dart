import 'package:flutter/material.dart';
import 'package:my_tv_app/Modules/Main/MobileData/VideoLibrary/all_videu_list.dart';
import 'package:my_tv_app/Modules/Main/MobileData/mobile_data_show.dart';
import 'package:sizer/sizer.dart';
import 'Modules/Channels/home_chanels_screen.dart';
import 'Modules/Main/All/Movie/channel.dart';
import 'Modules/Main/All/Movie/movie_list_screen.dart';
import 'Modules/Main/All/Settings/add_cirtification_file.dart';
import 'Modules/Main/All/Settings/geniral_settings.dart';
import 'Modules/Main/All/Settings/settings_screen.dart';
import 'Modules/Main/All/Settings/switch_device_mode.dart';
import 'Modules/Main/All/Settings/time_style.dart';
import 'Modules/Main/All/Settings/tv_program_guide.dart';
import 'Modules/Main/All/home.dart';
import 'Modules/Main/All/multyScreen/all_channels.dart';
import 'Modules/Main/All/multyScreen/channels_multy_screen_list.dart';
import 'Modules/Main/All/multyScreen/favoret.dart';
import 'Modules/Main/All/multyScreen/multy_screen.dart';
import 'Modules/Main/LinkOrChannelsFolder/link_or_channel_folder.dart';
import 'Modules/Main/MobileData/LocalFolder/local_folder_view.dart';
import 'Modules/Main/MobileData/MusicLibrary/all_music_list.dart';
import 'Modules/Main/MobileData/XtreamCode/vpn/vpn_list.dart';
import 'Modules/Main/MobileData/XtreamCode/vpn/vpn_sertification.dart';
import 'Modules/Main/MobileData/XtreamCode/xtream_code_login_screen.dart';
import 'Modules/Main/UsersList/Users_list.dart';
import 'Modules/Main/login_type.dart';
import 'Modules/Splash/logo_screen.dart';
import 'Modules/loding_user_chanels_screen.dart';
import 'package:provider/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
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
          // HomeChannelsScreen.roudName: (cox) => const HomeChannelsScreen(),
          LinkOrChannelsFolder.roudName: (cox) => const LinkOrChannelsFolder(),
          UsersListScreen.roudName: (cox) => const UsersListScreen(),
          // LodingUserChanelsScreen.roudName: (cox) =>
          //     const LodingUserChanelsScreen(),
          // MovieListScreen.roudName: (cox) => MovieListScreen(
          //       urlink: '',
          //     ),
          SettingsScreen.roudName: (cox) => const SettingsScreen(),
          // ignore: equal_keys_in_map
          XtreamCodeLoginScreen.roudName: (cox) =>
              const XtreamCodeLoginScreen(),
          VpnListScreen.roudName: (cox) => const VpnListScreen(),
          VpnCertificationScreen.roudName: (cox) =>
              const VpnCertificationScreen(),
          // HomeScreen.roudName: (cox) =>  HomeScreen(),
          // ChannelView.roudName: (cox) => ChannelView(''),
          MultyScreen.roudName: (cox) => const MultyScreen(),
          ChannelsMultyScreen.roudName: (cox) => const ChannelsMultyScreen(),
          FavorateChannelScreen.roudName: (cox) =>
              const FavorateChannelScreen(),

          AllChannelScreen.roudName: (cox) => const AllChannelScreen(),
          GeniralSettingScreen.roudName: (cox) => const GeniralSettingScreen(),
          AddCertificationFile.roudName: (cox) => const AddCertificationFile(),
          SwitchDeviceModeScreen.roudName: (cox) =>
              const SwitchDeviceModeScreen(),
          TimeStyleScreen.roudName: (cox) => const TimeStyleScreen(),
          TvProgramGuideScreen.roudName: (cox) => const TvProgramGuideScreen(),
        },
      );
    });
  }
}
