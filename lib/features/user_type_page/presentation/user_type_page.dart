import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skillrift/cores/routes/routes.dart';
import 'package:skillrift/cores/routes/routes_generator.dart';
import 'package:skillrift/cores/utils/colors.dart';
import 'package:skillrift/cores/utils/local_storage.dart';
import 'package:skillrift/features/user_type_page/provider/user_type_provider.dart';
import 'package:skillrift/shared_widgets/custom_text.dart';

class UserTypePage extends StatefulWidget {
  const UserTypePage({super.key});

  @override
  State<UserTypePage> createState() => _UserTypePageState();
}

class _UserTypePageState extends State<UserTypePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 12),
          child: Consumer<UserTypeProvider>(
            builder: (context, userPro, child) => Column(
              children: [
                Center(
                  child: CustomText(
                    dataStr: 'SkillRift',
                    fontWeight: .bold,
                    fontSize: 28,
                    color: primaryColor,
                  ),
                ),
                SizedBox(height: 25),
                Center(
                  child: CustomText(
                    dataStr: 'How do you want to use SkillRift?',
                    fontWeight: .bold,
                    fontSize: 28,
                    textAlign: .center,
                  ),
                ),
                SizedBox(height: 15),
                Center(
                  child: SizedBox(
                    width: 340,
                    child: CustomText(
                      dataStr:
                          'Select your primary role to customize your experience. You can always switch this later in your settings.',
                      fontWeight: .w400,
                      fontSize: 16,
                      textAlign: .center,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  height: 250,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: bgColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 0.5,
                        spreadRadius: 0.8,
                        blurStyle: .normal,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -40,
                        top: -40,
                        child: Container(
                          height: 140,
                          width: 140,
                          decoration: BoxDecoration(
                            color: Color(0xffe8e8fd),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 20,
                        left: 20,
                        child: CircleAvatar(
                          backgroundColor: Color(0xffEFF4FF),
                          radius: 35,
                          child: Center(
                            child: Image.asset(
                              "assets/images/icons/freelancer.png",
                              fit: BoxFit.cover,
                              height: 35,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 25,
                        left: 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Freelancer",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 8), // spacing
                            SizedBox(
                              width: 350,
                              child: Text(
                                "I want to offer my services, find exciting projects, and build my professional portfolio.",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.left,
                              ),
                            ),
                            SizedBox(height: 20), // spacing
                            GestureDetector(
                              onTap: () async {
                                await userPro.saveRole("FREELANCER");

                                RoutesGenerator.navigateToPage(
                                  context,
                                  Routes.loginRoutes,
                                );
                              },
                              child: Row(
                                mainAxisAlignment: .start,
                                crossAxisAlignment: .center,
                                children: [
                                  Text(
                                    "Continue as Freelancer",
                                    style: TextStyle(
                                      color: primaryColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(width: 150),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: primaryColor,
                                    fontWeight: .bold,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  height: 250,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: bgColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 0.5,
                        spreadRadius: 0.8,
                        blurStyle: .normal,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -40,
                        top: -40,
                        child: Container(
                          height: 140,
                          width: 140,
                          decoration: BoxDecoration(
                            color: Color(0xffe8e8fd),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 20,
                        left: 20,
                        child: CircleAvatar(
                          backgroundColor: Color(0xffEFF4FF),
                          radius: 35,
                          child: Center(
                            child: Image.asset(
                              "assets/images/icons/client.png",
                              fit: BoxFit.cover,
                              height: 35,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 25,
                        left: 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Client",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 8), // spacing
                            SizedBox(
                              width: 350,
                              child: Text(
                                "I want to hire top talent, manage projects, and scale my business efficiently.",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.left,
                              ),
                            ),
                            SizedBox(height: 20), // spacing
                            GestureDetector(
                              onTap: () async {
                                await userPro.saveRole("CLIENT");
                                RoutesGenerator.navigateToPage(
                                  context,
                                  Routes.loginRoutes,
                                );
                              },
                              child: Row(
                                mainAxisAlignment: .start,
                                crossAxisAlignment: .center,
                                children: [
                                  Text(
                                    "Continue as Client",
                                    style: TextStyle(
                                      color: Color(0xff006C49),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(width: 150),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Color(0xff006C49),
                                    fontWeight: .bold,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                RichText(
                  text: TextSpan(
                    style: TextStyle(color: Colors.black, fontSize: 14),
                    children: [
                      TextSpan(
                        text: "Already have an account? ",
                        style: TextStyle(fontSize: 16, fontWeight: .w500),
                      ),
                      WidgetSpan(
                        child: GestureDetector(
                          onTap: () {
                            RoutesGenerator.navigateToPage(
                              context,
                              Routes.signupRoutes,
                            );
                          },
                          child: Text(
                            "Sign up",
                            style: TextStyle(
                              color: primaryColor,
                              fontSize: 16,
                              fontWeight: .w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
