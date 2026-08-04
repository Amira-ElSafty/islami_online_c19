import 'package:flutter/material.dart';
import 'package:islami_online_c19/providers/most_recent_provider.dart';
import 'package:islami_online_c19/ui/home/home_screen.dart';
import 'package:islami_online_c19/ui/home/tabs/hadeth/hadeth_details_screen.dart';
import 'package:islami_online_c19/ui/home/tabs/quran/details/sura_details_screen.dart';
import 'package:islami_online_c19/utils/app_routes.dart';
import 'package:islami_online_c19/utils/app_theme.dart';
import 'package:provider/provider.dart';
import 'ui/home/tabs/quran/details/sura_details_screen1.dart';

void main() {
  runApp(ChangeNotifierProvider(
      create: (context) => MostRecentProvider(),
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.homeRouteName,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      routes: {
        AppRoutes.homeRouteName: (context) => HomeScreen(),
        AppRoutes.suraDetailsRouteName: (context) => SuraDetailsScreen(),
        AppRoutes.hadethDetailsRouteName: (context) => HadethDetailsScreen(),
        AppRoutes.suraDetails1RouteName: (context) => SuraDetailsScreen1(),
      },
    );
  }
}
