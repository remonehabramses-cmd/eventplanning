import 'package:event_planning/tabs/custome_widgets/custom_elevated_button.dart';
import 'package:event_planning/tabs/custome_widgets/custom_text_field.dart';
import 'package:event_planning/ui/auth/login/login_screen.dart';
import 'package:event_planning/ui/home_screen.dart';
import 'package:event_planning/utils/assets_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../utils/app_colors.dart';
class RegisterScreen extends StatefulWidget {
  static const String routename='Register';
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFF2FEFF),
        title: Text(AppLocalizations.of(context)!.register,style: TextStyle(
          color: AppColors.blackColor,fontSize: 16
        ),),
        centerTitle: true,
      ),
      backgroundColor: Color(0xFFF2FEFF),
      body: Padding(
        padding:EdgeInsets.symmetric(
          horizontal:width*0.03 ,
          vertical: height*0.01
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(AssetsManager.appLogo,height: height*0.25,),
              SizedBox(height: height*0.02,),
              CustomTextField(hintText:AppLocalizations.of(context)!.name,
                preficIcon:const Icon(Icons.person),),
              SizedBox(height: height*0.02,),
              CustomTextField(hintText:AppLocalizations.of(context)!.email,
                preficIcon:const Icon(Icons.email_outlined),),
              SizedBox(height: height*0.02,),
              CustomTextField(hintText:AppLocalizations.of(context)!.password,
                preficIcon:const Icon(Icons.key_off_outlined) ,
              sufficIcon:const Icon(Icons.password),
              obscureText: true,),
              SizedBox(height: height*0.02,),
              CustomTextField(hintText:AppLocalizations.of(context)!.re_password,
                preficIcon:const Icon(Icons.key_off_outlined) ,
                sufficIcon:const Icon(Icons.password),
                obscureText: true,),
              SizedBox(height: height*0.02,),

              CustomElevatedButton(text:AppLocalizations.of(context)!.create_acount,
                onButtonClicked:register,),
              SizedBox(height: height*0.02,),
              Text.rich(
                textAlign: TextAlign.center,
                  TextSpan(children:[
                TextSpan(text:AppLocalizations.of(context)!.already_have_account,
                    style: TextStyle(
                  color: AppColors.blackColor,
                  fontSize: 16
                )),
                TextSpan(text:AppLocalizations.of(context)!.login,
                    recognizer:TapGestureRecognizer()..onTap=(){
                  Navigator.of(context).pushNamed(LoginScreen.routename);
                    },
                    style: TextStyle(
                  color: AppColors.primaryLight,
                  fontSize: 20,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.primaryLight
                )),
              ])),
            ],
          ),
        ),
      ),
    );
  }

  void register(){
    Navigator.of(context).pushReplacementNamed(HomeScreen.routename);
  }
}
