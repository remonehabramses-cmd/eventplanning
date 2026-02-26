import 'package:event_planning/provider/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../provider/app_theme_provider.dart';

class ThemeBottomSheet extends StatefulWidget {
  const ThemeBottomSheet({super.key});

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var themeProvider =Provider.of<AppThemeProvider>(context);
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: (){
              //change theme to dark
              themeProvider.changeTheme(ThemeMode.dark);
            },
            child: themeProvider.isDarkMode()?
                getSelectedItemWidget(AppLocalizations.of(context)!.dark) :
                getUnSelectedItemWidget(AppLocalizations.of(context)!.dark)
          ),
          SizedBox(height: height*0.02,),
          InkWell(
            onTap: (){
              //change theme to light
              themeProvider.changeTheme(ThemeMode.light);
            },
              child: themeProvider.appTheme==ThemeMode.light ?
              getSelectedItemWidget(AppLocalizations.of(context)!.light) :
              getUnSelectedItemWidget(AppLocalizations.of(context)!.light)
    ),
        ],
      ),
    );
  }

  Widget getSelectedItemWidget(String text){ //shakl l row fl buttom sheet lama yab2a seelected
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text,style: TextStyle(
            color: Colors.blue,fontSize: 20
        ),),
        Icon(Icons.check_box,size: 25,color: Colors.blue,)
      ],
    );
  }
  Widget getUnSelectedItemWidget(String text){ //shakl l row fe buttom sheet lma yab2a unselected
    return Row(
      children: [
        Text(text,style: TextStyle(
            color: Colors.black,fontSize: 20
        ),),
      ],
    );

  }
}
