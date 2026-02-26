import 'package:event_planning/tabs/custome_widgets/custom_text_field.dart';
import 'package:event_planning/tabs/home_tab/event_item_widget.dart';
import 'package:event_planning/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FavouriteTab extends StatelessWidget {
  const FavouriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return  Scaffold(
      backgroundColor: Color(0xFFF2FEFF),
      body: Padding(
        padding:EdgeInsets.symmetric(horizontal:width*0.03),
        child: Padding(
          padding: EdgeInsets.only(top: height*0.1),
          child: Column(
            children: [
              CustomTextField(
                borderColor: AppColors.primaryLight,
                hintText:AppLocalizations.of(context)!.search_event,
                hintStyle: TextStyle(
                  color: AppColors.primaryLight,fontSize: 14,fontWeight: FontWeight.bold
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
        ),
      ),


    );
  }
}
