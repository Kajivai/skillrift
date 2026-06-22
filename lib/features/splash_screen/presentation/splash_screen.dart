import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skillrift/cores/utils/local_storage.dart';
import 'package:skillrift/features/home_page/presentation/home_page.dart';
import 'package:skillrift/features/login_page/presentation/login_page.dart';
import 'package:skillrift/features/onboarding_page/presentation/onboarding_page.dart';
import 'package:skillrift/features/onboarding_page/provider/oboarding_provider.dart';
import 'package:skillrift/features/splash_screen/provider/splash_screen_provide.dart';
import 'package:skillrift/features/user_type_page/presentation/user_type_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkuser();
    });
  }

  Future<void> checkuser() async {
    final splashPro = Provider.of<SplashScreenProvider>(context, listen: false);
    bool isloggedin = await LocalStorage.getBool(LocalStorage.isLoggedIn);
    if (isloggedin) {
      await splashPro.checkToken();
    }

    bool user = await LocalStorage.getBool(LocalStorage.onboard);

    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return; // prevent navigation if widget disposed

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => (user && !isloggedin)
            ? const UserTypePage()
            : (user && isloggedin && splashPro.valid == true)
            ? const HomePage()
            : (user && isloggedin && splashPro.valid == false)
            ? const UserTypePage()
            : const OnboardingPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final onboardPro = Provider.of<OnboardingProvider>(context, listen: false);
    return (onboardPro.isNewUser == false)
        ? Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 150),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Spacer(),
                    SizedBox(
                      height: 140,
                      child: Image.asset(
                        "assets/images/logo/logo.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                    Spacer(),
                    // Text(
                    //   "Version: 1.0.1",
                    //   style: TextStyle(
                    //     color: Colors.black,
                    //     fontWeight: .bold,
                    //     fontSize: 16,
                    //   ),
                    // ),
                    // Spacer(),
                  ],
                ),
              ),
            ),
          )
        : UserTypePage();
  }
}
