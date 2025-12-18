

import 'package:button_project/Screens/ButtomNav/custom_nav.dart';
import 'package:button_project/Screens/HomeScreen/home_screen.dart';
import 'package:button_project/Screens/ProfileScreen/profile_screen.dart';
import 'package:button_project/Screens/SearchScreen/search_screen.dart';
import 'package:get/get.dart';

import '../../SaveScreen/save_screen.dart';

class AppRoute{

  static const String buttonNav = "/buttonNav";
  static const String homeScreen = "/homeScreen";
  static const String searchScreen = "/searchScreen";
  static const String saveScreen = "/saveScreen";
  static const String profileScreen = "/profileScreen";

  static List<GetPage> routes =[

    GetPage(name: buttonNav, page: () => CustomNav()),
    GetPage(name: homeScreen, page: () => HomeScreen()),
    GetPage(name: searchScreen, page: () => SearchScreen()),
    GetPage(name: saveScreen, page: () => SaveScreen()),
    GetPage(name: profileScreen, page: () => ProfileScreen()),


  ];
}