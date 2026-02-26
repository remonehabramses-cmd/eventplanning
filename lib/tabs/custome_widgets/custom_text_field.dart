import 'package:event_planning/utils/app_colors.dart';
import 'package:flutter/material.dart';
class CustomTextField extends StatelessWidget {
  Color? borderColor;
  String? hintText;
  TextStyle? hintStyle;
  TextStyle? labelStyle;
  String? labelText;
  Widget? preficIcon;
  Widget? sufficIcon;
  bool obscureText;
  CustomTextField({this.borderColor,required this.hintText,
    this.labelText,this.hintStyle,
    this.labelStyle,this.preficIcon,this.sufficIcon,
  this.obscureText=false});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      obscuringCharacter: "*",
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        hintStyle: hintStyle ?? TextStyle(color: AppColors.greyColor,fontSize: 16),
        labelStyle: labelStyle?? TextStyle(color: AppColors.greyColor,fontSize: 16),
        prefixIcon: preficIcon,
        suffixIcon: sufficIcon,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            width: 2,
            color: borderColor ?? AppColors.greyColor

          )
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
                width: 2,
                color: borderColor ?? AppColors.greyColor
            )
        ),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
                width: 2,
                color: AppColors.redColor
            )
        ),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
                width: 2,
                color: AppColors.redColor
            )
        ),
      ),

    );
  }
}
