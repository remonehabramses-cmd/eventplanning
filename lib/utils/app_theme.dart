import 'package:event_planning/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme{
  static final ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.primaryLight,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      showUnselectedLabels: true,
      unselectedLabelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: AppColors.whiteColor
      ),
      selectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.whiteColor
      ),
      elevation: 0
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.primaryLight,
        shape:StadiumBorder(
          side: BorderSide(
            color: AppColors.whiteColor,
            width: 4
          )
        )
      ),


  );


  static final ThemeData darkTheme = ThemeData(
    primaryColor: AppColors.primaryDark,

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        showUnselectedLabels: true,
        unselectedLabelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.whiteColor
        ),
        selectedLabelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.whiteColor
        ),
        elevation: 0
      ),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.primaryDark,
          shape:StadiumBorder(
              side: BorderSide(
                  color: AppColors.whiteColor,
                  width: 4
              )
          )
  ),



  );

}