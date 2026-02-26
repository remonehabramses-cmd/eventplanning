import 'package:event_planning/tabs/custome_widgets/custom_elevated_button.dart';
import 'package:event_planning/tabs/custome_widgets/custom_text_field.dart';
import 'package:event_planning/ui/auth/create_account/register_screen.dart';
import 'package:event_planning/ui/home_screen.dart';
import 'package:event_planning/utils/assets_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../utils/app_colors.dart';

class LoginScreen extends StatefulWidget {
  static const String routename='Login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color(0xFFF2FEFF),
      body: Padding(
        padding:EdgeInsets.symmetric(
          horizontal:width*0.03 ,
          vertical: height*0.04
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(AssetsManager.appLogo,height: height*0.25,),
              SizedBox(height: height*0.02,),
              CustomTextField(hintText:AppLocalizations.of(context)!.email,
                preficIcon:const Icon(Icons.email_outlined),),
              SizedBox(height: height*0.02,),
              CustomTextField(hintText:AppLocalizations.of(context)!.password,
                preficIcon:const Icon(Icons.key_off_outlined) ,
              sufficIcon:const Icon(Icons.password),
              obscureText: true,),
              SizedBox(height: height*0.02,),
              TextButton(onPressed: (){
                //todo navigate to forget password
              }, child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      AppLocalizations.of(context)!.forget_password,style: TextStyle(
                      color: AppColors.blueColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,decorationColor: AppColors.primaryLight
                    ),),
                  )),
              SizedBox(height: height*0.02,),
              CustomElevatedButton(text:AppLocalizations.of(context)!.login, onButtonClicked: login,),
              SizedBox(height: height*0.02,),
              Text.rich(
                textAlign: TextAlign.center,
                  TextSpan(
                      children:[
                TextSpan(text:AppLocalizations.of(context)!.do_not_have_account,style: TextStyle(
                  color: AppColors.blackColor,
                  fontSize: 16
                )),
                TextSpan(text:AppLocalizations.of(context)!.create_acount,
                    recognizer: TapGestureRecognizer()..onTap = (){
                      Navigator.of(context).pushNamed(RegisterScreen.routename);
                    },
                    style: TextStyle(
                  color: AppColors.primaryLight,
                  fontSize: 20,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.primaryLight
                )),
              ])),
              SizedBox(height: height*0.02,),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      thickness: 2,
                      endIndent: 20,
                      indent: 40,
                      color: AppColors.primaryLight,
                    ),
                  ),
                  Text(AppLocalizations.of(context)!.or,style: TextStyle(
                    color: AppColors.primaryLight,
                    fontSize: 16
                  ),),
                  Expanded(
                    child: Divider(
                      thickness: 2,
                      indent: 20,
                      endIndent: 40,
                      color: AppColors.primaryLight,
                    ),
                  ),
                ],
              ),
              SizedBox(height: height*0.02,),
              CustomElevatedButton(
                onButtonClicked: (){
                  //todo login with google
                },
                text: AppLocalizations.of(context)!.login_with_google
                ,backgrouncolor: AppColors.whiteColor,
                textColor: TextStyle(
                    color:AppColors.primaryLight,
                  fontSize: 16
                ),
                icon: ImageIcon(AssetImage(AssetsManager.iconGoogle)),)


            ],
          ),
        ),
      ),

    );
  }

  void login(){
    Navigator.of(context).pushReplacementNamed(HomeScreen.routename);

  }
}
