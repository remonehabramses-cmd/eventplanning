import 'package:event_planning/provider/app_theme_provider.dart';
import 'package:event_planning/ui/language_bottom_sheet.dart';
import 'package:event_planning/provider/app_language_provider.dart';
import 'package:event_planning/ui/theme_bottom_sheet.dart';
import 'package:event_planning/utils/app_colors.dart';
import 'package:event_planning/utils/assets_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatefulWidget {
  static const String routename='HomeScreen';
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var languageProvider= Provider.of<AppLanguageProvider>(context);
    var themeProvider= Provider.of<AppThemeProvider>(context);
    return Scaffold(
      backgroundColor: Color(0xFFF2FEFF),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.primaryLight,
        toolbarHeight: height*0.20,
        shape:const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(60)
          ),
        ),
        title: Row(
          children: [
            Image.asset(AssetsManager.routeLogo,),
            SizedBox(width: width*0.05,),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Route Academy',style: TextStyle(
                  fontSize: 24,fontWeight: FontWeight.bold,color: AppColors.whiteColor
                ),),
                Text('route@gmail.com',style: TextStyle(
                  color: AppColors.whiteColor,fontSize: 16
                ),)
              ],
            )

          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.language,style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
            ),),
            SizedBox(height: height*0.02,),
            InkWell(
              onTap: (){
                showLanguageBottomSheet();
              },
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: Colors.blue,
                        width: 2
                    )
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(languageProvider.appLanguage=='en'?
                    AppLocalizations.of(context)!.english:
                    AppLocalizations.of(context)!.arabic,
                      style: TextStyle(
                          color: Colors.blue,
                          fontSize: 20
                      ),
                    ),
                    Icon(Icons.arrow_drop_down,size: 35,color: Colors.blue,)
                  ],
                ),
              ),
            ),
            SizedBox(height: height*0.02,),



            Text(AppLocalizations.of(context)!.theme,style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
            ),),
            SizedBox(height: height*0.02,),
            InkWell(
              onTap: (){
                showThemeBottomSheet();
              },
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: Colors.blue,
                        width: 2
                    )
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(themeProvider.isDarkMode()?
                    AppLocalizations.of(context)!.dark:
                    AppLocalizations.of(context)!.light
                      ,style: TextStyle(
                          color: Colors.blue,
                          fontSize: 20
                      ),
                    ),
                    Icon(Icons.arrow_drop_down,size: 35,color: Colors.blue,)
                  ],
                ),
              ),
            ),
            Spacer(),
            ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
                ),
                padding: EdgeInsets.symmetric(vertical:height*0.01 ,horizontal:width*0.04 )
              ),

                onPressed: (){},
                child: Row(
                  children: [
                    Icon(Icons.logout,color: AppColors.whiteColor,size: 20,),
                    SizedBox(width: width*0.02,),
                    Text(AppLocalizations.of(context)!.logout,style: TextStyle(
                      color: AppColors.whiteColor,fontSize: 20
                    ),)
                  ],
                ),

            ),
            SizedBox(height: height*0.02,)
          ]
        ),
      ),
    );
  }

  void showLanguageBottomSheet() {
    showModalBottomSheet(context: context,
        builder: (context)=>LanguageBottomSheet());
  }

  void showThemeBottomSheet() {
    showModalBottomSheet(context: context,
        builder: (context)=>ThemeBottomSheet()
    );

  }
}
