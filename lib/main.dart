import 'package:flutter/material.dart';
import 'package:flutter01/src/constants/app_colors.dart';
import 'package:flutter01/src/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter01/src/features/auth/presentation/screens/register_screen.dart';
import 'package:flutter01/src/features/auth/presentation/screens/welcome_screen.dart';
import 'package:flutter01/src/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:flutter01/src/routing/app_router.dart';




void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My First love',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'SansSerif'
       
      ),
      initialRoute: AppRoutes.Welcome,
      routes: {
        AppRoutes.Welcome: (context) => const WelcomeScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.dashboard: (context) => const DashboardScreen(),
        AppRoutes.register: (context) => const RegisterScreen(),
    
    
      }
    );
  }
}