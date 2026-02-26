import 'dart:async';
import 'package:event_planning/ui/auth/login/login_screen.dart';
import 'package:event_planning/ui/home_screen.dart';
import 'package:event_planning/utils/assets_manager.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  static const String routename='splash screen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
      const Duration(seconds: 3),
          () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF2FEFF),
      body: Center(
        child: Image.asset(AssetsManager.splashScreen),
        ),
      );
  }
}
