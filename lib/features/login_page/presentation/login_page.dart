import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skillrift/cores/routes/routes.dart';
import 'package:skillrift/cores/routes/routes_generator.dart';
import 'package:skillrift/cores/utils/colors.dart';
import 'package:skillrift/cores/utils/helper.dart';
import 'package:skillrift/cores/utils/local_storage.dart';
import 'package:skillrift/cores/utils/status_util.dart';
import 'package:skillrift/features/login_page/provider/login_provide.dart';
import 'package:skillrift/shared_widgets/custom_button.dart';
import 'package:skillrift/shared_widgets/custom_text.dart';
import 'package:skillrift/shared_widgets/custom_textformfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 25),
          child: Center(
            child: SingleChildScrollView(
              child: Container(
                height: MediaQuery.of(context).size.height * 0.7,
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
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Consumer<LoginProvider>(
                  builder: (context, loginPro, child) => Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 40,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Center(
                            child: SizedBox(
                              height: 80,
                              width: 110,
                              child: Image.asset(
                                "assets/images/logo/logo.png",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          Center(
                            child: SizedBox(
                              width: 300,
                              child: CustomText(
                                dataStr:
                                    "Sign in to continue your professional journey.",
                                fontWeight: .w400,
                                fontSize: 16,
                                textAlign: .center,
                              ),
                            ),
                          ),
                          SizedBox(height: 40),
                          CustomTextformfield(
                            controller: loginPro.emailController,
                            labelText: "Email",
                            onChanged: (email) {
                              loginPro.email = email;
                              loginPro.emailController.text = email;
                            },
                            validator: (email) {
                              if (email!.isEmpty) {
                                return "Please provide email";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 20),
                          CustomTextformfield(
                            controller: loginPro.passwordController,
                            labelText: "Password",
                            obscureText: loginPro.isvisible,
                            suffixIcon: IconButton(
                              onPressed: () {
                                loginPro.visibility();
                              },
                              icon: Icon(
                                (loginPro.isvisible)
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: Colors.grey,
                              ),
                            ),
                            onChanged: (password) {
                              loginPro.password = password;
                              loginPro.passwordController.text = password;
                            },
                            validator: (password) {
                              if (password!.isEmpty) {
                                return "Please provide password";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 10),
                          Align(
                            alignment: .centerRight,
                            child: GestureDetector(
                              onTap: () {},
                              child: CustomText(
                                dataStr: "Forgot password?",
                                fontWeight: .bold,
                                fontSize: 16,
                                color: primaryColor,
                                decoration: .underline,
                              ),
                            ),
                          ),
                          SizedBox(height: 15),
                          CustomButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                await loginPro.login();
                                if (loginPro.status == StatusUtil.success) {
                                  displaySnackBar(
                                    loginPro.successMsg!,
                                    context,
                                  );
                                  await LocalStorage.saveBool(
                                    LocalStorage.isLoggedIn,
                                    true,
                                  );
                                  Future.delayed(Duration(seconds: 3), () {
                                    RoutesGenerator.navigateToPageWithoutStack(
                                      context,
                                      Routes.homeRoutes,
                                    );
                                  });
                                } else if (loginPro.status ==
                                    StatusUtil.error) {
                                  displayErrorSnackBar(
                                    loginPro.errorMsg!,
                                    context,
                                  );
                                }
                              }
                            },
                            btnName: "Sign In",
                            icon: Icon(Icons.arrow_forward),
                          ),
                          Spacer(),
                          Center(
                            child: RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontWeight: .bold,
                                  fontSize: 16,
                                ),
                                children: [
                                  TextSpan(text: "Don't have an account? "),
                                  WidgetSpan(
                                    child: GestureDetector(
                                      onTap: () {
                                        RoutesGenerator.navigateToPage(
                                          context,
                                          Routes.signupRoutes,
                                        );
                                      },
                                      child: CustomText(
                                        dataStr: "Register now",
                                        fontWeight: .bold,
                                        fontSize: 16,
                                        color: primaryColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Spacer(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
