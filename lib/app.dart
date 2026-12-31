import 'package:flutter/material.dart';
import 'package:teraslaris_app/screens/splash_screen.dart';
import 'package:teraslaris_app/theme/app_theme.dart';

class TerasLarisApp extends StatelessWidget {
  const TerasLarisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TerasLaris',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.terang,
      home: const SplashScreen(),
    );
  }
}