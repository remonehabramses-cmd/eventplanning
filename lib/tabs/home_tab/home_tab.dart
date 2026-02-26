import 'package:event_planning/tabs/home_tab/event_item_widget.dart';
import 'package:event_planning/tabs/home_tab/tab_event_widet.dart';
import 'package:event_planning/utils/app_colors.dart';
import 'package:event_planning/utils/assets_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class HomeTab extends StatefulWidget {
  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int selectedIndex=0;

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    List<String>eventsNameList=[
      AppLocalizations.of(context)!.all,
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
    return  Scaffold(
      backgroundColor: Color(0xFFF2FEFF),
      appBar: AppBar(
        backgroundColor: AppColors.primaryLight,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppLocalizations.of(context)!.welcome_back,style: TextStyle(
                  fontSize: 14,
                  color: AppColors.whiteColor
                ),),
                Text('Route Academy',style: TextStyle(
                    fontSize: 24,
                    color: AppColors.whiteColor,
                  fontWeight: FontWeight.bold
                ),),

              ],
            ),
            Row(
              children: [
                Icon(Icons.sunny,color: AppColors.whiteColor,),
                SizedBox(width: width*0.02,),
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: width*0.02,
                      vertical: height*0.01
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.whiteColor,
                  ),
                  child:Text('EN',style: TextStyle(
                      color: AppColors.primaryLight,
                      fontSize: 14,
                      fontWeight: FontWeight.bold
                  ),),
                )

              ],
            ),

          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            height: height*0.14,
            padding: EdgeInsets.symmetric(
              horizontal: width*0.04,
              vertical:height*0.01
            ),
            decoration: const BoxDecoration(
                color: AppColors.primaryLight,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(35),
                bottomRight: Radius.circular(35)
              ),
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset(AssetsManager.iconMap),
                    Text('Cairo , Egypt',style: TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: 14,
                    ),)
                  ],
                ),
                DefaultTabController(length: eventsNameList.length,
                    child: TabBar(
                      onTap: (index){
                        selectedIndex=index;
                        setState(() {

                        });
                      },
                        isScrollable:true ,
                        indicatorColor:AppColors.transaprentColor,
                        dividerColor: AppColors.transaprentColor,
                        tabAlignment: TabAlignment.start,
                        labelPadding: EdgeInsets.symmetric(horizontal: width*0.01,vertical: height*0.01),
                        tabs: eventsNameList.map((eventName){
                      return TabEventWidet(
                          eventName: eventName,
                          isSelected: selectedIndex == eventsNameList.indexOf(eventName), //htdeni l index ly gowa l list bta3i
                          backgroundColor: AppColors.whiteColor,
                        textSelectedStyle:TextStyle(
                          color: AppColors.primaryLight,fontSize: 16
                        ) ,
                        textUnSelectedStyle:TextStyle(
                            color: AppColors.whiteColor,fontSize: 16
                        ) ,
                      );


                    }).toList()
                      //m3aya al list men no3 string w ana 3iza a3red widget fa hast5dm map 3shan t7awel list of string to list of widget


    ))
              ],
            ),

          ),
          Expanded(child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width*0.04,vertical: height*0.02 ),
            child: ListView.builder(
                itemBuilder: (context,index){
                  return EventItemWidget();
                },
              itemCount: 20,
            ),
          )
          )

        ],
      ),
    );
  }
}
