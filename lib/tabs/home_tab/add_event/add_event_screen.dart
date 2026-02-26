import 'package:event_planning/tabs/home_tab/tab_event_widet.dart';
import 'package:event_planning/utils/app_colors.dart';
import 'package:event_planning/utils/assets_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class AddEventScreen extends StatefulWidget {
  static const String routename='add event';

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  int selectedIndex=0;

  @override
  Widget build(BuildContext context) {
    List<String>eventsNameList=[
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workShop,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];
    List<String>imageNameList=[
      AssetsManager.sportImage,
      AssetsManager.birthdayImage,
      AssetsManager.meetingImage,
      AssetsManager.gamingImage,
      AssetsManager.workShopImage,
      AssetsManager.bookClubImage,
      AssetsManager.exhibitionImage,
      AssetsManager.holidayImage,
      AssetsManager.eatingImage,
    ];
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Color(0xFFF2FEFF),
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: AppColors.primaryLight
        ),
        backgroundColor: Color(0xFFF2FEFF),
        title: Text(AppLocalizations.of(context)!.create_event,style: TextStyle(
          color: AppColors.primaryLight,
          fontSize: 20,
        ),),centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical:height*0.01,
          horizontal: width*0.04
        ),
        child: Column(
          children: [
           ClipRRect(
             borderRadius: BorderRadius.circular(16),
             child: Image.asset(imageNameList[selectedIndex]),
           ),
            Padding(
              padding:EdgeInsets.only(top: height*0.02),
              child: Container(
                height: height*0.05,
                child: ListView.separated(
                    scrollDirection:Axis.horizontal,
                    itemBuilder: (context,index){
                    return InkWell(
                      onTap: (){
                        selectedIndex=index;
                        setState(() {

                        });

                      },
                      child: TabEventWidet(
                          eventName: eventsNameList[index],
                          isSelected: selectedIndex==index,
                        borderColor: AppColors.primaryLight,
                        backgroundColor: AppColors.primaryLight,
                        textSelectedStyle:TextStyle(
                            color: AppColors.whiteColor,fontSize: 16
                        ) ,
                        textUnSelectedStyle:TextStyle(
                            color: AppColors.primaryLight,fontSize: 16
                        ) ,),
                    );

                },
                    separatorBuilder: (context,index){
                    return SizedBox(width: width*0.02,);
                    },
                    itemCount: eventsNameList.length),
              ),
            )
          ],
        ),
      ),
    );

  }
}
