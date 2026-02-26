import 'package:event_planning/provider/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class LanguageBottomSheet extends StatefulWidget {
  const LanguageBottomSheet({super.key});

  @override
  State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var languageProvider =Provider.of<AppLanguageProvider>(context);
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: (){
              //change language to english
              languageProvider.changeLanguage('en');
            },
            child: languageProvider.appLanguage=='en'?
                getSelectedItemWidget(AppLocalizations.of(context)!.english) :
                getUnSelectedItemWidget(AppLocalizations.of(context)!.english)
          ),
          SizedBox(height: height*0.02,),
          InkWell(
            onTap: (){
              //change language to arabic
              languageProvider.changeLanguage('ar');
            },
              child: languageProvider.appLanguage=='ar' ?
              getSelectedItemWidget(AppLocalizations.of(context)!.arabic) :
              getUnSelectedItemWidget(AppLocalizations.of(context)!.arabic)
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
