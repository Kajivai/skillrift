import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skillrift/features/home_page/presentation/home_page.dart';
import 'package:skillrift/features/home_page/provider/home_provider.dart';
import 'package:skillrift/features/login_page/presentation/login_page.dart';
import 'package:skillrift/features/login_page/provider/login_provide.dart';
import 'package:skillrift/features/onboarding_page/presentation/onboarding_page.dart';
import 'package:skillrift/features/onboarding_page/provider/oboarding_provider.dart';
import 'package:skillrift/features/signup_page/presentation/signup_page.dart';
import 'package:skillrift/features/signup_page/provider/signup_provider.dart';
import 'package:skillrift/features/splash_screen/presentation/splash_screen.dart';
import 'package:skillrift/features/splash_screen/provider/splash_screen_provide.dart';
import 'package:skillrift/features/user_type_page/presentation/user_type_page.dart';
import 'package:skillrift/features/user_type_page/provider/user_type_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => OnboardingProvider()),
        ChangeNotifierProvider(create: (context) => LoginProvider()),
        ChangeNotifierProvider(create: (context) => SignupProvider()),
        ChangeNotifierProvider(create: (context) => UserTypeProvider()),
        ChangeNotifierProvider(create: (context) => SplashScreenProvider()),
        ChangeNotifierProvider(create: (context) => SignupProvider()),
        ChangeNotifierProvider(create: (context) => UserTypeProvider()),
        ChangeNotifierProvider(create: (context) => HomeProvider()),
      ],
      child: MaterialApp(
        title: 'SkillRift',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: HomePage(),
      ),
    );
  }
}
