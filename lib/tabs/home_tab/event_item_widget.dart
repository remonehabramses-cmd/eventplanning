import 'package:event_planning/utils/app_colors.dart';
import 'package:event_planning/utils/assets_manager.dart';
import 'package:flutter/material.dart';
class EventItemWidget extends StatelessWidget {
  const EventItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: height*0.01
      ),
      height: height*0.3,
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.primaryLight,
          width: 2
        ),
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(AssetsManager.birthdayImage,
        ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              vertical: height*0.005,
              horizontal: width*0.02
            ),
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppColors.whiteColor
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('22',style: TextStyle(
                  color: AppColors.primaryLight,
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),),
                Text('Dec',style: TextStyle(
                    color: AppColors.primaryLight,
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                ),),
              ],
            ),
          ),
         Container(
           margin: EdgeInsets.all(10),
           height: height*0.05,
           padding: EdgeInsets.all(8),
           decoration: BoxDecoration(
             borderRadius: BorderRadius.circular(10),
             color: AppColors.whiteColor,
           ),
           child: const Row(
             //mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               Expanded(
                 child: Text('This is a Birthday Party ',style: TextStyle(
                   color: AppColors.blackColor,
                   fontSize: 14,
                   fontWeight: FontWeight.bold
                 ),),
               ),
               ImageIcon(AssetImage(AssetsManager.iconFavourite),color: AppColors.primaryLight,)
             ],
           ),
         )
        ],
      ),
    );
  }
}
