import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skillrift/cores/routes/routes.dart';
import 'package:skillrift/cores/routes/routes_generator.dart';
import 'package:skillrift/cores/utils/local_storage.dart';
import 'package:skillrift/cores/utils/string.dart';
import 'package:skillrift/features/login_page/presentation/login_page.dart';
import 'package:skillrift/features/onboarding_page/provider/oboarding_provider.dart';
import 'package:skillrift/shared_widgets/custom_button.dart';
import 'package:skillrift/shared_widgets/custom_text.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Consumer<OnboardingProvider>(
            builder: (context, onboardPro, child) =>
                (onboardPro.onboardCount == 0)
                ? Column(
                    children: [
                      GestureDetector(
                        onTap: () async {
                          await LocalStorage.saveBool(
                            LocalStorage.onboard,
                            true,
                          );

                          RoutesGenerator.navigateToPageWithoutStack(
                            context,
                            Routes.usertypeRoutes,
                          );
                        },
                        child: Align(
                          alignment: Alignment.topRight,
                          child: CustomText(
                            dataStr: skipStr,
                            fontWeight: .bold,
                            fontSize: 16,
                            color: Colors.blueGrey,
                            decoration: .underline,
                          ),
                        ),
                      ),
                      Expanded(child: SizedBox(height: 50)),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Image.asset(
                          "assets/images/onboarding/findfreelancer.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 300,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            top: BorderSide(color: Colors.grey, width: 0.5),
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: .center,
                          crossAxisAlignment: .center,
                          children: [
                            Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  3,
                                  (index) => Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0,
                                    ),
                                    child: Icon(
                                      Icons.circle,
                                      size: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 15),
                            CustomText(
                              dataStr: findStr,
                              fontWeight: .bold,
                              fontSize: 28,
                              color: Color(0xff0B1C30),
                            ),
                            SizedBox(height: 10),
                            CustomText(
                              dataStr: findParaStr,
                              fontWeight: .w400,
                              fontSize: 16,
                              color: Color(0xff464555),
                              textAlign: .center,
                            ),
                            SizedBox(height: 40),
                            CustomButton(
                              onPressed: () {
                                onboardPro.onBoardCount();
                              },
                              btnName: continueStr,
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                : (onboardPro.onboardCount == 1)
                ? Column(
                    children: [
                      GestureDetector(
                        onTap: () async {
                          await LocalStorage.saveBool(
                            LocalStorage.onboard,
                            true,
                          );

                          RoutesGenerator.navigateToPageWithoutStack(
                            context,
                            Routes.usertypeRoutes,
                          );
                        },
                        child: Align(
                          alignment: Alignment.topRight,
                          child: CustomText(
                            dataStr: skipStr,
                            fontWeight: .bold,
                            fontSize: 16,
                            color: Colors.blueGrey,
                            decoration: .underline,
                          ),
                        ),
                      ),
                      Expanded(child: SizedBox(height: 10)),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Image.asset(
                          "assets/images/onboarding/hire.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Expanded(child: SizedBox(height: 10)),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 300,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            top: BorderSide(color: Colors.grey, width: 0.5),
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: .center,
                          crossAxisAlignment: .center,
                          children: [
                            Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  3,
                                  (index) => Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0,
                                    ),
                                    child: Icon(
                                      Icons.circle,
                                      size: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 15),
                            CustomText(
                              dataStr: hireStr,
                              fontWeight: .bold,
                              fontSize: 28,
                              color: Color(0xff0B1C30),
                            ),
                            SizedBox(height: 10),
                            CustomText(
                              dataStr: hireParaStr,
                              fontWeight: .w400,
                              fontSize: 16,
                              color: Color(0xff464555),
                              textAlign: .center,
                            ),
                            SizedBox(height: 40),
                            CustomButton(
                              onPressed: () {
                                onboardPro.onBoardCount();
                              },
                              btnName: continueStr,
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                : (onboardPro.onboardCount == 2)
                ? Column(
                    children: [
                      GestureDetector(
                        onTap: () async {
                          await LocalStorage.saveBool(
                            LocalStorage.onboard,
                            true,
                          );

                          RoutesGenerator.navigateToPageWithoutStack(
                            context,
                            Routes.usertypeRoutes,
                          );
                        },
                        child: Align(
                          alignment: Alignment.topRight,
                          child: CustomText(
                            dataStr: skipStr,
                            fontWeight: .bold,
                            fontSize: 16,
                            color: Colors.blueGrey,
                            decoration: .underline,
                          ),
                        ),
                      ),
                      Expanded(child: SizedBox(height: 10)),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Image.asset(
                          "assets/images/onboarding/findjob.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Expanded(child: SizedBox(height: 10)),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 300,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            top: BorderSide(color: Colors.grey, width: 0.5),
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: .center,
                          crossAxisAlignment: .center,
                          children: [
                            Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  3,
                                  (index) => Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0,
                                    ),
                                    child: Icon(
                                      Icons.circle,
                                      size: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 15),
                            CustomText(
                              dataStr: "Find Jobs",
                              fontWeight: .bold,
                              fontSize: 28,
                              color: Color(0xff0B1C30),
                            ),
                            SizedBox(height: 10),
                            CustomText(
                              dataStr:
                                  "Search/Find jobs related to your skills",
                              fontWeight: .w400,
                              fontSize: 16,
                              color: Color(0xff464555),
                              textAlign: .center,
                            ),
                            SizedBox(height: 64),
                            CustomButton(
                              onPressed: () {
                                onboardPro.onBoardCount();
                              },
                              btnName: continueStr,
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          RoutesGenerator.navigateToPageWithoutStack(
                            context,
                            Routes.usertypeRoutes,
                          );
                        },
                        child: Align(
                          alignment: Alignment.topRight,
                          child: CustomText(
                            dataStr: skipStr,
                            fontWeight: .bold,
                            fontSize: 16,
                            color: Colors.blueGrey,
                            decoration: .underline,
                          ),
                        ),
                      ),
                      Expanded(child: SizedBox(height: 50)),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Image.asset(
                          "assets/images/onboarding/buildcareer.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Expanded(child: SizedBox(height: 10)),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 300,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            top: BorderSide(color: Colors.grey, width: 0.5),
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: .center,
                          crossAxisAlignment: .center,
                          children: [
                            Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  3,
                                  (index) => Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0,
                                    ),
                                    child: Icon(
                                      Icons.circle,
                                      size: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 15),
                            CustomText(
                              dataStr: careerStr,
                              fontWeight: .bold,
                              fontSize: 28,
                              color: Color(0xff0B1C30),
                            ),
                            SizedBox(height: 10),
                            CustomText(
                              dataStr: careerParaStr,
                              fontWeight: .w400,
                              fontSize: 16,
                              color: Color(0xff464555),
                              textAlign: .center,
                            ),
                            SizedBox(height: 18),
                            CustomButton(
                              onPressed: () async {
                                await LocalStorage.saveBool(
                                  LocalStorage.onboard,
                                  true,
                                );

                                RoutesGenerator.navigateToPageWithoutStack(
                                  context,
                                  Routes.usertypeRoutes,
                                );
                              },
                              btnName: continueStr,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
