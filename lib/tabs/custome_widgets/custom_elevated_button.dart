import 'package:event_planning/utils/app_colors.dart';
import 'package:flutter/material.dart';
class CustomElevatedButton extends StatelessWidget {
  String text;
  Widget? icon;
  Color? backgrouncolor;
  TextStyle? textColor;
  Function onButtonClicked;
  CustomElevatedButton({required this.text,this.icon,
    this.backgrouncolor,
    this.textColor,
    required this.onButtonClicked});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
          backgroundColor: backgrouncolor ?? AppColors.blueColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: AppColors.primaryLight,width: 2
            )
          ),
          padding: EdgeInsets.symmetric(vertical:height*0.02 ,horizontal:width*0.04 )
      ),

      onPressed: (){
        onButtonClicked();
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon ?? SizedBox(),
          SizedBox(width: width*0.02,),
          Text(text, style:textColor ?? TextStyle(
              color: AppColors.whiteColor,fontSize: 20
          ),)
        ],
      ),

    );
  }
}
