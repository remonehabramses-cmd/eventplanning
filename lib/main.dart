import 'package:event_planning/provider/app_theme_provider.dart';
import 'package:event_planning/tabs/home_tab/add_event/add_event_screen.dart';
import 'package:event_planning/ui/auth/create_account/register_screen.dart';
import 'package:event_planning/ui/auth/login/login_screen.dart';
import 'package:event_planning/ui/splash_screen.dart';
import 'package:event_planning/utils/app_theme.dart';
import 'package:event_planning/provider/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ui/home_screen.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context)=>AppLanguageProvider()),
      ChangeNotifierProvider(create: (context)=>AppThemeProvider())
    ],

      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider=Provider.of<AppThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.routename,
      routes: {
        HomeScreen.routename:(context)=>HomeScreen(),
        SplashScreen.routename:(context)=>SplashScreen(),
        LoginScreen.routename:(context)=>LoginScreen(),
        RegisterScreen.routename: (context) => RegisterScreen(),
        AddEventScreen.routename:(context)=>AddEventScreen()
      },
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(languageProvider.appLanguage),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode:themeProvider.appTheme,
    );
  }
}
