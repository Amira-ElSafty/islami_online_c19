import 'package:flutter/material.dart';
import 'package:islami_online_c19/utils/app_styles.dart';

import 'app_colors.dart';

class AppTheme {
  static final ThemeData darkTheme = ThemeData(
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      // backgroundColor: AppColors.primaryColor,
      //   type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.whiteColor,
      unselectedItemColor: AppColors.blackColor,
      selectedLabelStyle: AppStyles.bold12White,
    ),
    textTheme: TextTheme(headlineLarge: AppStyles.bold16White),
  );
}
