import 'package:flutter/material.dart';

import 'routes.dart';
import 'splash_screen.dart';
import 'home_screen01.dart';
import 'home_screen02.dart';
import 'home_screen03.dart';
import 'home_screen04.dart';
import 'home_slidebar.dart' hide HomeDrawer;
import 'add_city.dart';
import 'search_city.dart';
import 'my_location.dart';
import 'news.dart';
import 'settings.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: AppRoutes.splash,

      routes: {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.home1: (_) => const WeatherScreen(),
        AppRoutes.home2: (_) => const WeatherScreen2(),
        AppRoutes.home3: (_) => const WeatherDetailScreen(),
        AppRoutes.home4: (_) => const WeatherCalendarScreen(),
        AppRoutes.search: (_) => const SearchScreen(),
        AppRoutes.location: (_) => const MyLocation(),
        AppRoutes.news: (_) => const NewsDetailScreen(),
        AppRoutes.settings: (_) => const SettingsScreen(),
        AppRoutes.home_slidebar: (_) => const HomeDrawer(),
        AppRoutes.city: (_) => const AddCityScreen(),


      },
    );
  }
}
