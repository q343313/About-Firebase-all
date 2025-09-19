


import 'package:allaboutfirebase/config/domains/appcolors.dart';
import 'package:flutter/material.dart';

class AppThemes{


  static final ThemeData lightthemedata = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.scaffoldlightmode
    ),
    scaffoldBackgroundColor: AppColors.scaffoldlightmode,
    brightness:  Brightness.light,
    textTheme: TextTheme(
      bodySmall: TextStyle(color: AppColors.textlightmode),
      bodyLarge: TextStyle(color: AppColors.textlightmode)
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonlightmode,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
      )
    )
  );
  static final ThemeData darkthemedata = ThemeData(
      appBarTheme: AppBarTheme(
          backgroundColor: AppColors.scaffolddarkmode
      ),
      scaffoldBackgroundColor: AppColors.scaffolddarkmode,
      brightness:  Brightness.dark,
      textTheme: TextTheme(
          bodySmall: TextStyle(color: AppColors.textdarkmode),
          bodyLarge: TextStyle(color: AppColors.textdarkmode)
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.buttondarkmode,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
          )
      )
  );

}