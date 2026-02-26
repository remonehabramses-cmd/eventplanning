import 'package:event_planning/utils/app_colors.dart';
import 'package:flutter/material.dart';
class TabEventWidet extends StatelessWidget {
  String eventName;
  bool isSelected;
  Color backgroundColor;
  TextStyle textSelectedStyle;
  TextStyle textUnSelectedStyle;
  Color? borderColor;
  TabEventWidet({required this.eventName,
    required this.isSelected,
    required this.backgroundColor,
    required this.textSelectedStyle,
    required this.textUnSelectedStyle,
  this.borderColor});

  @override
  Widget build(BuildContext context) {

    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: width*0.04,vertical: height*0.01),
      decoration:BoxDecoration(
          color: isSelected ?backgroundColor: AppColors.transaprentColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: borderColor??AppColors.whiteColor,
          width: 2
        )
      ) ,
      child: Text(eventName,style:
      isSelected ? textSelectedStyle : textUnSelectedStyle

      ),
    );
  }
}
