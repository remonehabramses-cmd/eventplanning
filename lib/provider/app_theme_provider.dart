import 'package:flutter/material.dart';

class AppThemeProvider extends ChangeNotifier{
// el class dh byshel el data aly lma tt8ayr hat2sr f aktr men mkan wel function ely hat5aleha tt8ayr
  ThemeMode appTheme = ThemeMode.light;

  void changeTheme(ThemeMode newTheme){
    if(appTheme==newTheme){
      return ;
    }
    appTheme=newTheme;
    notifyListeners();
  }
  bool isDarkMode(){
    return appTheme==ThemeMode.dark;

}

}