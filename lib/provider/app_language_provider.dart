import 'package:flutter/material.dart';

class AppLanguageProvider extends ChangeNotifier{
  //data lma t8ayr hat2sr f aktr men mkan hya al lo8a
  // el class dh byshel el data aly lma tt8ayr hat2sr f aktr men mkan wel function ely hat5aleha tt8ayr
  String appLanguage='en';

  void changeLanguage(String newLanguage)//el language al gdeda ely l user hy5trha
 {
   if(appLanguage==newLanguage){
     return;
  }
   appLanguage=newLanguage;
   notifyListeners();

  }
}