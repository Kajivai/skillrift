import 'dart:io';
import 'dart:math';

import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skillrift/cores/routes/routes.dart';
import 'package:skillrift/cores/routes/routes_generator.dart';
import 'package:skillrift/cores/utils/colors.dart';
import 'package:skillrift/cores/utils/helper.dart';
import 'package:skillrift/cores/utils/local_storage.dart';
import 'package:skillrift/cores/utils/status_util.dart';
import 'package:skillrift/cores/utils/string_list.dart';
import 'package:skillrift/features/signup_page/model/district_model.dart';
import 'package:skillrift/features/signup_page/model/province_model.dart';
import 'package:skillrift/features/signup_page/provider/signup_provider.dart';
import 'package:skillrift/shared_widgets/custom_button.dart';
import 'package:skillrift/shared_widgets/custom_dropdownmenu.dart';
import 'package:skillrift/shared_widgets/custom_tagformfield.dart';
import 'package:skillrift/shared_widgets/custom_text.dart';
import 'package:skillrift/shared_widgets/custom_textformfield.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  @override
  void initState() {
    super.initState();
    fetchdata();
  }

  void fetchdata() async {
    final signupProvider = Provider.of<SignupProvider>(context, listen: false);
    role = await LocalStorage.getString(LocalStorage.role);
    setState(() {
      signupProvider.role = role;
    });
    await signupProvider.getProvinces();
    await signupProvider.getWorkCategory();
  }

  String? role;

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bgColor,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, fontWeight: .bold, size: 30),
        ),
        title: Text(
          "SkillRift",
          style: TextStyle(
            color: primaryColor,
            fontWeight: .bold,
            fontSize: 26,
          ),
        ),
      ),
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(color: bgColor),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: SingleChildScrollView(
              child: Container(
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
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Consumer<SignupProvider>(
                  builder: (context, signupPro, child) => Form(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          (signupPro.role == "FREELANCER")
                              ? Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.25,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Colors
                                            .grey, // ✅ bottom border color
                                        width: 1.0, // ✅ thickness
                                      ),
                                    ),
                                    color: Color(0xffEFF4FF),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(16),
                                      topRight: Radius.circular(16),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: .center,
                                    children: [
                                      Icon(
                                        (signupPro.step == 0)
                                            ? Icons.person
                                            : (signupPro.step == 1)
                                            ? Icons.badge
                                            : (signupPro.step == 2)
                                            ? Icons.engineering
                                            : (signupPro.step == 3)
                                            ? Icons.work
                                            : (signupPro.step == 4)
                                            ? Icons.school
                                            : (signupPro.step == 5)
                                            ? Icons.tune
                                            : (signupPro.step == 6)
                                            ? Icons.verified_user
                                            : null,
                                        color: primaryColor,
                                        size: 60,
                                      ),
                                      CustomText(
                                        dataStr: (signupPro.step == 0)
                                            ? "Personal Info"
                                            : (signupPro.step == 1)
                                            ? "Profile Details"
                                            : (signupPro.step == 2)
                                            ? "Skills & Expertise"
                                            : (signupPro.step == 3)
                                            ? "Portfolio"
                                            : (signupPro.step == 4)
                                            ? "Education & Certifications"
                                            : (signupPro.step == 5)
                                            ? "Work Preferences"
                                            : (signupPro.step == 6)
                                            ? "Payment & Verification"
                                            : null,
                                        fontWeight: .bold,
                                        fontSize: 24,
                                        color: primaryColor,
                                      ),
                                      EasyStepper(
                                        fitWidth: true,
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20,
                                        ),
                                        borderThickness: 0.5,
                                        activeStep: signupPro.step,
                                        stepRadius: 25,
                                        showLoadingAnimation: false,
                                        lineStyle: .new(
                                          lineType: .normal,
                                          lineThickness: 4,
                                          finishedLineColor: primaryColor,
                                        ),
                                        titleTextStyle: TextStyle(
                                          fontWeight: .w500,
                                        ),
                                        steps: [
                                          EasyStep(
                                            customStep: GestureDetector(
                                              onTap: () {
                                                signupPro.gotoStep(
                                                  0,
                                                  "Personal Info",
                                                  Icon(
                                                    Icons.person,
                                                    color: primaryColor,
                                                    size: 34,
                                                  ),
                                                );
                                              },
                                              child: CircleAvatar(
                                                radius: 22,
                                                backgroundColor:
                                                    signupPro.step >= 0
                                                    ? primaryColor
                                                    : Colors.grey,
                                                child: Text(
                                                  '1',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            title: 'Personal\nInfo',
                                          ),
                                          EasyStep(
                                            customStep: GestureDetector(
                                              onTap: () {
                                                signupPro.gotoStep(
                                                  1,
                                                  "Profile Details",
                                                  Icon(
                                                    Icons.badge,
                                                    color: primaryColor,
                                                    size: 34,
                                                  ),
                                                );
                                              },
                                              child: CircleAvatar(
                                                radius: 22,
                                                backgroundColor:
                                                    signupPro.step >= 1
                                                    ? primaryColor
                                                    : Colors.grey,
                                                child: Text(
                                                  '2',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            title: 'Profile\nDetails',
                                          ),
                                          EasyStep(
                                            customStep: GestureDetector(
                                              onTap: () {
                                                signupPro.gotoStep(
                                                  2,
                                                  "Skills & Expertise",
                                                  Icon(
                                                    Icons.engineering,
                                                    color: primaryColor,
                                                    size: 34,
                                                  ),
                                                );
                                              },
                                              child: CircleAvatar(
                                                radius: 22,
                                                backgroundColor:
                                                    signupPro.step >= 2
                                                    ? primaryColor
                                                    : Colors.grey,
                                                child: Text(
                                                  '3',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            title: 'Skills & Expertise',
                                          ),
                                          EasyStep(
                                            customStep: GestureDetector(
                                              onTap: () {
                                                signupPro.gotoStep(
                                                  3,
                                                  "Portfolio",
                                                  Icon(
                                                    Icons.work,
                                                    color: primaryColor,
                                                    size: 34,
                                                  ),
                                                );
                                              },
                                              child: CircleAvatar(
                                                radius: 22,
                                                backgroundColor:
                                                    signupPro.step >= 3
                                                    ? primaryColor
                                                    : Colors.grey,
                                                child: Text(
                                                  '4',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            title: 'Portfolio',
                                          ),
                                          EasyStep(
                                            customStep: GestureDetector(
                                              onTap: () {
                                                signupPro.gotoStep(
                                                  4,
                                                  "Education & Certifications",
                                                  Icon(
                                                    Icons.school,
                                                    color: primaryColor,
                                                    size: 34,
                                                  ),
                                                );
                                              },
                                              child: CircleAvatar(
                                                radius: 22,
                                                backgroundColor:
                                                    signupPro.step >= 4
                                                    ? primaryColor
                                                    : Colors.grey,
                                                child: Text(
                                                  '5',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            title: 'Education & Certifications',
                                          ),
                                          EasyStep(
                                            customStep: GestureDetector(
                                              onTap: () {
                                                signupPro.gotoStep(
                                                  5,
                                                  "Work Preferences",
                                                  Icon(
                                                    Icons.tune,
                                                    color: primaryColor,
                                                    size: 34,
                                                  ),
                                                );
                                              },
                                              child: CircleAvatar(
                                                radius: 22,
                                                backgroundColor:
                                                    signupPro.step >= 5
                                                    ? primaryColor
                                                    : Colors.grey,
                                                child: Text(
                                                  '6',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            title: 'Work\nPreferences',
                                          ),
                                          EasyStep(
                                            customStep: GestureDetector(
                                              onTap: () {
                                                signupPro.gotoStep(
                                                  6,
                                                  "Payment & Verification",
                                                  Icon(
                                                    Icons.verified_user,
                                                    color: primaryColor,
                                                    size: 34,
                                                  ),
                                                );
                                              },
                                              child: CircleAvatar(
                                                radius: 22,
                                                backgroundColor:
                                                    signupPro.step >= 6
                                                    ? primaryColor
                                                    : Colors.grey,
                                                child: Text(
                                                  '7',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            title: 'Payment & Verification',
                                          ),
                                        ],
                                        onStepReached: (index) => setState(
                                          () => signupPro.step = index,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.25,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Colors
                                            .grey, // ✅ bottom border color
                                        width: 1.0, // ✅ thickness
                                      ),
                                    ),
                                    color: Color(0xffEFF4FF),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(16),
                                      topRight: Radius.circular(16),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: .center,
                                    children: [
                                      Icon(
                                        (signupPro.step == 0)
                                            ? Icons.person
                                            : (signupPro.step == 1)
                                            ? Icons.location_on
                                            : (signupPro.step == 2)
                                            ? Icons.business
                                            : null,
                                        color: primaryColor,
                                        size: 60,
                                      ),
                                      CustomText(
                                        dataStr: (signupPro.step == 0)
                                            ? "Personal Info"
                                            : (signupPro.step == 1)
                                            ? "Other Details"
                                            : (signupPro.step == 2)
                                            ? "Business Details"
                                            : null,
                                        fontWeight: .bold,
                                        fontSize: 24,
                                        color: primaryColor,
                                      ),
                                      EasyStepper(
                                        fitWidth: true,
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20,
                                        ),
                                        borderThickness: 0.5,
                                        activeStep: signupPro.step,
                                        stepRadius: 25,
                                        showLoadingAnimation: false,
                                        lineStyle: .new(
                                          lineType: .normal,
                                          lineThickness: 4,
                                          finishedLineColor: primaryColor,
                                        ),
                                        titleTextStyle: TextStyle(
                                          fontWeight: .w500,
                                        ),
                                        steps: [
                                          EasyStep(
                                            customStep: GestureDetector(
                                              onTap: () {
                                                signupPro.gotoStep(
                                                  0,
                                                  "Basic Info",
                                                  Icon(
                                                    Icons.person,
                                                    color: primaryColor,
                                                    size: 34,
                                                  ),
                                                );
                                              },
                                              child: CircleAvatar(
                                                radius: 22,
                                                backgroundColor:
                                                    signupPro.step >= 0
                                                    ? primaryColor
                                                    : Colors.grey,
                                                child: Text(
                                                  '1',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            title: 'Basic\nInfo',
                                          ),
                                          EasyStep(
                                            customStep: GestureDetector(
                                              onTap: () {
                                                signupPro.gotoStep(
                                                  1,
                                                  "Other Details",
                                                  Icon(
                                                    Icons.location_on,
                                                    color: primaryColor,
                                                    size: 34,
                                                  ),
                                                );
                                              },
                                              child: CircleAvatar(
                                                radius: 22,
                                                backgroundColor:
                                                    signupPro.step >= 1
                                                    ? primaryColor
                                                    : Colors.grey,
                                                child: Text(
                                                  '2',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            title: 'Other\nDetails',
                                          ),
                                          EasyStep(
                                            customStep: GestureDetector(
                                              onTap: () {
                                                signupPro.gotoStep(
                                                  2,
                                                  "Business Details",
                                                  Icon(
                                                    Icons.business,
                                                    color: primaryColor,
                                                    size: 34,
                                                  ),
                                                );
                                              },
                                              child: CircleAvatar(
                                                radius: 22,
                                                backgroundColor:
                                                    signupPro.step >= 2
                                                    ? primaryColor
                                                    : Colors.grey,
                                                child: Text(
                                                  '3',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            title: 'Business\nDetails',
                                          ),
                                        ],
                                        onStepReached: (index) => setState(
                                          () => signupPro.step = index,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 15.0,
                              left: 15,
                              right: 15,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                ?(signupPro.formTitle == null &&
                                        signupPro.role == "FREELANCER")
                                    ? Icon(
                                        Icons.person,
                                        color: primaryColor,
                                        size: 34,
                                      )
                                    : (signupPro.formTitle == null &&
                                          signupPro.role == "CLIENT")
                                    ? Icon(
                                        Icons.person,
                                        color: primaryColor,
                                        size: 34,
                                      )
                                    : signupPro.titleIcon,
                                SizedBox(width: 15),
                                CustomText(
                                  dataStr:
                                      (signupPro.formTitle == null &&
                                          signupPro.role == "FREELANCER")
                                      ? "Personal Info"
                                      : (signupPro.formTitle == null &&
                                            signupPro.role == "CLIENT")
                                      ? "Basic Info"
                                      : signupPro.formTitle,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 24,
                                ),
                              ],
                            ),
                          ),
                          (signupPro.role == "FREELANCER")
                              ? Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0,
                                  ),
                                  child: (signupPro.step == 0)
                                      ? Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Divider(
                                              thickness: 2,
                                              color: const Color.fromARGB(
                                                141,
                                                158,
                                                158,
                                                158,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Full name",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.nameController,
                                              labelText: "e.g Ram Bahadur",
                                              prefixIcon: Icon(Icons.person),
                                              onChanged: (name) {
                                                signupPro.nameController.text =
                                                    name;
                                                signupPro
                                                        .freelancerInfo
                                                        .fullName =
                                                    name;
                                              },
                                              validator: (name) {
                                                if (name!.isEmpty) {
                                                  return "Please provide name.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // email
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Email Address",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.emailController,
                                              labelText: "e.g you@gmail.com",
                                              prefixIcon: Icon(Icons.mail),
                                              onChanged: (email) {
                                                signupPro.emailController.text =
                                                    email;
                                                signupPro.freelancerInfo.email =
                                                    email;
                                              },
                                              validator: (email) {
                                                if (email!.isEmpty) {
                                                  return "Please provide email.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // phone number
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Phone Number",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.phoneController,
                                              keyboardType: .number,
                                              labelText: "98XXXXXXXX",
                                              prefixIcon: Icon(Icons.phone),
                                              onChanged: (phone) {
                                                signupPro.phoneController.text =
                                                    phone;
                                                signupPro.freelancerInfo.phone =
                                                    phone;
                                              },
                                              validator: (phone) {
                                                if (phone!.isEmpty) {
                                                  return "Please provide phone.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // password
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Create Password",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.passwordController,
                                              labelText: "Min. 8 characters",
                                              obscureText: signupPro.isvisible,
                                              prefixIcon: Icon(Icons.lock),
                                              suffixIcon: IconButton(
                                                onPressed: () {
                                                  signupPro.visibility();
                                                },
                                                icon: Icon(
                                                  (signupPro.isvisible)
                                                      ? Icons.visibility
                                                      : Icons.visibility_off,
                                                ),
                                              ),
                                              onChanged: (password) {
                                                signupPro
                                                        .passwordController
                                                        .text =
                                                    password;
                                              },
                                              validator: (phone) {
                                                if (phone!.isEmpty) {
                                                  return "Please provide phone.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // confirm password
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Confirm Password",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.cpasswordController,
                                              labelText: "Min. 8 characters",
                                              obscureText: signupPro.isvisible,
                                              prefixIcon: Icon(Icons.lock),
                                              suffixIcon: IconButton(
                                                onPressed: () {
                                                  signupPro.visibility();
                                                },
                                                icon: Icon(
                                                  (signupPro.isvisible)
                                                      ? Icons.visibility
                                                      : Icons.visibility_off,
                                                ),
                                              ),
                                              onChanged: (password) {
                                                signupPro
                                                        .cpasswordController
                                                        .text =
                                                    password;
                                                if (signupPro
                                                        .passwordController
                                                        .text ==
                                                    signupPro
                                                        .cpasswordController
                                                        .text) {
                                                  signupPro
                                                          .freelancerInfo
                                                          .password =
                                                      password;
                                                }
                                              },
                                              validator: (password) {
                                                if (password!.isEmpty) {
                                                  return "Please provide password.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // citizenship number
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr:
                                                  "Citizenship Card Number",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.citizenNOController,
                                              inputFormatters: [
                                                signupPro.citizenFormatter,
                                              ],
                                              keyboardType: .number,
                                              labelText: "XX-XX-XX-XXXXX",
                                              prefixIcon: Icon(
                                                Icons.card_membership,
                                              ),
                                              onChanged: (citizenship) {
                                                signupPro
                                                        .citizenNOController
                                                        .text =
                                                    citizenship;
                                                signupPro
                                                        .freelancerInfo
                                                        .citizenshipNumber =
                                                    citizenship;
                                              },
                                              validator: (citizenship) {
                                                if (citizenship!.isEmpty) {
                                                  return "Please provide citizenship number.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // Province
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Province",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomDropdownFormField<Provinces>(
                                              items: signupPro.provinceList,
                                              displayString: (p) =>
                                                  p.provinceName!,
                                              onChanged: (province) async {
                                                signupPro
                                                    .clearDistrictSelection();
                                                signupPro.province =
                                                    province!.provinceName;
                                                signupPro
                                                        .freelancerInfo
                                                        .province =
                                                    province.provinceName;
                                                await signupPro.getDistricts(
                                                  province.provinceId!,
                                                );
                                              },
                                              validator: (provinces) {
                                                if (provinces == null) {
                                                  return "Please select province";
                                                }
                                                return null;
                                              },
                                            ),

                                            // District
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "District",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomDropdownFormField<Districts>(
                                              value: signupPro.districtValue,
                                              items: signupPro.districtList,
                                              displayString: (d) =>
                                                  d.districtName!,
                                              onChanged: (district) async {
                                                setState(() {
                                                  signupPro.districtValue =
                                                      district;
                                                  signupPro.district =
                                                      district!.districtName;
                                                  signupPro
                                                          .freelancerInfo
                                                          .district =
                                                      district.districtName;
                                                });
                                              },
                                              validator: (provinces) {
                                                if (provinces == null) {
                                                  return "Please select province";
                                                }
                                                return null;
                                              },
                                            ),
                                          ],
                                        )
                                      : (signupPro.step == 1)
                                      ? Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Divider(
                                              thickness: 2,
                                              color: const Color.fromARGB(
                                                141,
                                                158,
                                                158,
                                                158,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Profile Picture",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            Container(
                                              width: MediaQuery.of(
                                                context,
                                              ).size.width,

                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                border: Border.all(
                                                  color: Colors.grey,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  10.0,
                                                ),
                                                child: FormField<String>(
                                                  validator: (value) {
                                                    if (signupPro.result !=
                                                        "VALID") {
                                                      return signupPro.result ??
                                                          "Please upload a valid photo";
                                                    }
                                                    return null;
                                                  },
                                                  builder: (fieldState) => Column(
                                                    children: [
                                                      Row(
                                                        crossAxisAlignment:
                                                            .center,
                                                        children: [
                                                          Spacer(),
                                                          CustomButton(
                                                            onPressed: () {
                                                              signupPro
                                                                  .pickImageForDetection();
                                                            },
                                                            btnName:
                                                                "Upload Photo",
                                                            height: 20,
                                                            width: 160,
                                                          ),
                                                          Spacer(),
                                                        ],
                                                      ),
                                                      if (signupPro.result ==
                                                          "VALID")
                                                        SizedBox(
                                                          height: 100,
                                                          child: Image.file(
                                                            signupPro
                                                                .imagedetect!,
                                                          ),
                                                        ),
                                                      if (signupPro.result !=
                                                          null)
                                                        CustomText(
                                                          dataStr:
                                                              signupPro.result,
                                                          fontWeight: .bold,
                                                          fontSize: 14,
                                                          color:
                                                              (signupPro
                                                                      .result ==
                                                                  "VALID")
                                                              ? Colors.green
                                                              : Colors.red,
                                                        ),
                                                      if (fieldState.hasError)
                                                        Text(
                                                          fieldState.errorText!,
                                                          style:
                                                              const TextStyle(
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),

                                            // Title
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Professional Title",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.titleController,
                                              labelText: "e.g Web Developer",
                                              prefixIcon: Icon(Icons.title),
                                              onChanged: (title) {
                                                signupPro.titleController.text =
                                                    title;
                                                signupPro.freelancerInfo.title =
                                                    title;
                                              },
                                              validator: (title) {
                                                if (title!.isEmpty) {
                                                  return "Please provide title.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // Bio
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Short Bio",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.bioController,
                                              labelText: "Hello, I am......",
                                              expands: false,
                                              maxLength: 500,
                                              maxLines: 5,
                                              textAlignVertical: .top,
                                              alignLabelWithHint: true,
                                              onChanged: (bio) {
                                                signupPro.bioController.text =
                                                    bio;
                                                signupPro.freelancerInfo.bio =
                                                    bio;
                                              },
                                              validator: (bio) {
                                                if (bio!.isEmpty) {
                                                  return "Please provide bio.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // Language Spoken
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Language Spoken",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTagformfield(
                                              decoration: const InputDecoration(
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                        Radius.circular(12),
                                                      ),
                                                ),
                                                hintText:
                                                    'Enter Languages separate with comma (,)',
                                              ),
                                              onValueChanged: (value) {
                                                setState(() {
                                                  signupPro.languageList =
                                                      value;
                                                });
                                                signupPro
                                                        .freelancerInfo
                                                        .languages =
                                                    signupPro.languageList;
                                              },
                                              onFieldSubmitted: (value) {},
                                              validator: (tags) {
                                                if (tags!.isEmpty) {
                                                  return "Please provide the languages you speak";
                                                }
                                                return null;
                                              },
                                            ),
                                          ],
                                        )
                                      : (signupPro.step == 2)
                                      ? Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Divider(
                                              thickness: 2,
                                              color: const Color.fromARGB(
                                                141,
                                                158,
                                                158,
                                                158,
                                              ),
                                            ),

                                            // Years of Experience
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Years of Experience",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.yoeController,
                                              inputFormatters: [
                                                signupPro.yoeFormatter,
                                              ],
                                              keyboardType: .number,
                                              labelText: "e.g 5",
                                              prefixIcon: Icon(
                                                Icons.calendar_today,
                                              ),
                                              onChanged: (yoe) {
                                                signupPro.yoeController.text =
                                                    yoe;
                                                signupPro
                                                        .freelancerInfo
                                                        .experience =
                                                    yoe;
                                              },
                                              validator: (yoe) {
                                                if (yoe!.isEmpty) {
                                                  return "Please provide YOE.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // Hourly Rate
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Hourly Rate (Rs.)",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.rateController,
                                              keyboardType: .number,
                                              labelText: "e.g 500",
                                              prefixIcon: Icon(Icons.money),
                                              onChanged: (rate) {
                                                signupPro.rateController.text =
                                                    rate;
                                                signupPro.freelancerInfo.rate =
                                                    double.parse(rate);
                                              },
                                              validator: (rate) {
                                                if (rate!.isEmpty) {
                                                  return "Please provide hourly rate.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // Skills
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Skills",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTagformfield(
                                              decoration: const InputDecoration(
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                        Radius.circular(12),
                                                      ),
                                                ),
                                                hintText:
                                                    'Enter Skills separate with comma (,)',
                                              ),
                                              onValueChanged: (skills) {
                                                setState(() {
                                                  signupPro.skillList = skills;
                                                  signupPro
                                                          .freelancerInfo
                                                          .skills =
                                                      skills;
                                                });
                                              },
                                              onFieldSubmitted: (value) {},
                                              validator: (skills) {
                                                if (skills!.isEmpty) {
                                                  return "Please provide the skills you have.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // Work Category
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Work Category",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomDropdownFormField<String>(
                                              items: signupPro.workCategoryList,
                                              displayString: (wc) => wc,
                                              onChanged: (wc) {
                                                setState(() {
                                                  signupPro.workCategory = wc;
                                                  signupPro
                                                          .freelancerInfo
                                                          .workCategories =
                                                      wc;
                                                });
                                              },
                                              validator: (wc) {
                                                if (wc == null) {
                                                  return "Please select Work Category";
                                                }
                                                return null;
                                              },
                                            ),
                                            if (signupPro.workCategory ==
                                                "Other")
                                              CustomTextformfield(
                                                controller: signupPro
                                                    .workcategoryController,
                                                labelText:
                                                    "e.g Web Development",
                                                prefixIcon: Icon(
                                                  Icons.category,
                                                ),
                                                onChanged: (workcategory) {
                                                  signupPro
                                                          .workcategoryController
                                                          .text =
                                                      workcategory;
                                                  signupPro
                                                          .freelancerInfo
                                                          .workCategories =
                                                      workcategory;
                                                },
                                                validator: (workcategory) {
                                                  if (workcategory!.isEmpty) {
                                                    return "Please provide workcategory.";
                                                  }
                                                  return null;
                                                },
                                              ),
                                          ],
                                        )
                                      : (signupPro.step == 3)
                                      ? Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Divider(
                                              thickness: 2,
                                              color: const Color.fromARGB(
                                                141,
                                                158,
                                                158,
                                                158,
                                              ),
                                            ),
                                            SizedBox(height: 10),

                                            // Portfolio Files
                                            CustomText(
                                              dataStr: "Upload Portfolio Files",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            Container(
                                              width: MediaQuery.of(
                                                context,
                                              ).size.width,

                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                border: Border.all(
                                                  color: Colors.grey,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  10.0,
                                                ),
                                                child: FormField<String>(
                                                  validator: (value) {
                                                    if (!signupPro
                                                        .hasPortfolioFile) {
                                                      return "Please upload a valid file";
                                                    }
                                                    return null;
                                                  },
                                                  builder: (fieldState) => Column(
                                                    children: [
                                                      Row(
                                                        crossAxisAlignment:
                                                            .center,
                                                        children: [
                                                          Spacer(),
                                                          CustomButton(
                                                            onPressed: () {
                                                              signupPro
                                                                  .pickPortfolio();
                                                            },
                                                            btnName:
                                                                "Upload Portfolio",
                                                            height: 20,
                                                            width: 160,
                                                          ),
                                                          Spacer(),
                                                        ],
                                                      ),
                                                      if (signupPro
                                                          .hasPortfolioFile)
                                                        CustomText(
                                                          dataStr: signupPro
                                                              .portfolioName,
                                                          fontWeight: .bold,
                                                          fontSize: 14,
                                                          color: Colors.green,
                                                        ),
                                                      if (fieldState.hasError)
                                                        Text(
                                                          fieldState.errorText!,
                                                          style:
                                                              const TextStyle(
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),

                                            // Project Links
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Project Links",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTagformfield(
                                              decoration: const InputDecoration(
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                        Radius.circular(12),
                                                      ),
                                                ),
                                                hintText:
                                                    'Enter Project Links separate with comma (,)',
                                              ),
                                              onValueChanged: (value) {
                                                setState(() {
                                                  signupPro.projectLinkList =
                                                      value;
                                                  signupPro
                                                          .freelancerInfo
                                                          .projectLinks =
                                                      value;
                                                });
                                              },
                                              onFieldSubmitted: (value) {},
                                              validator: (plinks) {
                                                if (plinks!.isEmpty) {
                                                  return "Please provide the project links you made";
                                                }
                                                return null;
                                              },
                                            ),
                                          ],
                                        )
                                      : (signupPro.step == 4)
                                      ? Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Divider(
                                              thickness: 2,
                                              color: const Color.fromARGB(
                                                141,
                                                158,
                                                158,
                                                158,
                                              ),
                                            ),
                                            SizedBox(height: 10),

                                            // Portfolio Files
                                            CustomText(
                                              dataStr: "Highest Qualification",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller: signupPro
                                                  .qualificationController,
                                              labelText:
                                                  "e.g Bachelors in Computer Application",
                                              onChanged: (qualification) {
                                                signupPro
                                                        .qualificationController
                                                        .text =
                                                    qualification;
                                                signupPro
                                                        .freelancerInfo
                                                        .certifications =
                                                    qualification;
                                              },
                                              validator: (qualification) {
                                                if (qualification!.isEmpty) {
                                                  return "Please provide the highest qualification you achived";
                                                }
                                                return null;
                                              },
                                            ),

                                            // Institution
                                            CustomText(
                                              dataStr: "Institution",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller: signupPro
                                                  .institutionController,
                                              labelText: "e.g ABC college",
                                              onChanged: (institution) {
                                                signupPro
                                                        .institutionController
                                                        .text =
                                                    institution;
                                                signupPro
                                                        .freelancerInfo
                                                        .education =
                                                    institution;
                                              },
                                              validator: (institution) {
                                                if (institution!.isEmpty) {
                                                  return "Please provide the institution name";
                                                }
                                                return null;
                                              },
                                            ),
                                          ],
                                        )
                                      : (signupPro.step == 5)
                                      ? Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Divider(
                                              thickness: 2,
                                              color: const Color.fromARGB(
                                                141,
                                                158,
                                                158,
                                                158,
                                              ),
                                            ),
                                            SizedBox(height: 10),

                                            // Preferred Work Hours
                                            CustomText(
                                              dataStr: "Preferred Work Hours",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.workHourController,
                                              inputFormatters: [
                                                signupPro.workHourFormatter,
                                              ],
                                              labelText: "e.g 07:00-16:00",
                                              onChanged: (wh) {
                                                signupPro
                                                        .workHourController
                                                        .text =
                                                    wh;
                                                signupPro
                                                        .freelancerInfo
                                                        .workHours =
                                                    wh;
                                              },
                                              validator: (wh) {
                                                if (wh!.isEmpty) {
                                                  return "Please provide your preferred work hour";
                                                }
                                                return null;
                                              },
                                            ),
                                            SizedBox(height: 5),
                                            CustomText(
                                              dataStr:
                                                  "Please add your time in 24 hour time format.(i.e. 01:00-17:00)",
                                              fontWeight: .w500,
                                              fontSize: 16,
                                            ),
                                            SizedBox(height: 10),

                                            // Availability
                                            CustomText(
                                              dataStr: "Availability",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomDropdownFormField<String>(
                                              items: availabilityList,
                                              displayString: (a) => a,
                                              onChanged: (a) {
                                                setState(() {
                                                  signupPro.availability = a;
                                                  signupPro
                                                          .freelancerInfo
                                                          .availability =
                                                      a;
                                                });
                                              },
                                              validator: (a) {
                                                if (a == null) {
                                                  return "Please select availability";
                                                }
                                                return null;
                                              },
                                            ),

                                            SizedBox(height: 10),

                                            // Work Type
                                            CustomText(
                                              dataStr: "Work Type",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomDropdownFormField<String>(
                                              items: workTypeList,
                                              displayString: (wt) => wt,
                                              onChanged: (wt) {
                                                setState(() {
                                                  signupPro.wrokPreference = wt;
                                                  signupPro
                                                          .freelancerInfo
                                                          .workType =
                                                      wt;
                                                });
                                              },
                                              validator: (wt) {
                                                if (wt!.isEmpty) {
                                                  return "Please select work type";
                                                }
                                                return null;
                                              },
                                            ),
                                          ],
                                        )
                                      : Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Divider(
                                              thickness: 2,
                                              color: const Color.fromARGB(
                                                141,
                                                158,
                                                158,
                                                158,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            // Portfolio Files
                                            CustomText(
                                              dataStr: "Upload Citizenship ID",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            Container(
                                              width: MediaQuery.of(
                                                context,
                                              ).size.width,

                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                border: Border.all(
                                                  color: Colors.grey,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  10.0,
                                                ),
                                                child: FormField<String>(
                                                  validator: (value) {
                                                    if (!signupPro
                                                        .hasCitizenshipFile) {
                                                      return "Please upload a valid file";
                                                    }
                                                    return null;
                                                  },
                                                  builder: (fieldState) => Column(
                                                    children: [
                                                      Row(
                                                        crossAxisAlignment:
                                                            .center,
                                                        children: [
                                                          Spacer(),
                                                          CustomButton(
                                                            onPressed: () {
                                                              signupPro
                                                                  .pickCitizenship();
                                                            },
                                                            btnName:
                                                                "Upload citizenship ID",
                                                            height: 20,
                                                            width: 160,
                                                          ),
                                                          Spacer(),
                                                        ],
                                                      ),
                                                      if (signupPro
                                                          .hasCitizenshipFile)
                                                        CustomText(
                                                          dataStr: signupPro
                                                              .citizenshipName,
                                                          fontWeight: .bold,
                                                          fontSize: 14,
                                                          color: Colors.green,
                                                        ),
                                                      if (fieldState.hasError)
                                                        Text(
                                                          fieldState.errorText!,
                                                          style:
                                                              const TextStyle(
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 10),

                                            // Availability
                                            CustomText(
                                              dataStr:
                                                  "Preffered Payment Method",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomDropdownFormField<String>(
                                              items: paymentMethodList,
                                              displayString: (pm) => pm,
                                              hintText: "Choose Payment Method",
                                              onChanged: (pm) {
                                                setState(() {
                                                  signupPro.paymentMethod = pm;
                                                  signupPro
                                                          .freelancerInfo
                                                          .paymentMethod =
                                                      pm;
                                                });
                                              },
                                              validator: (pm) {
                                                if (pm == null) {
                                                  return "Please select payment method";
                                                }
                                                return null;
                                              },
                                            ),

                                            SizedBox(height: 10),

                                            // Currency Preference
                                            CustomText(
                                              dataStr: "Currency Preference",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller: signupPro
                                                  .curencyPreferenceController,
                                              enabled: false,
                                              labelText: "NPR",
                                              onChanged: (cp) {
                                                signupPro
                                                        .curencyPreferenceController
                                                        .text =
                                                    cp;
                                              },
                                              validator: (cp) {
                                                if (cp!.isEmpty) {
                                                  return "Please provide your currency preference";
                                                }
                                                return null;
                                              },
                                            ),
                                            SizedBox(height: 10),
                                          ],
                                        ),
                                )
                              : (signupPro.role == "CLIENT")
                              ? Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0,
                                  ),
                                  child: (signupPro.step == 0)
                                      ? Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Divider(
                                              thickness: 2,
                                              color: const Color.fromARGB(
                                                141,
                                                158,
                                                158,
                                                158,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Full name",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.nameController,
                                              labelText: "e.g Ram Bahadur",
                                              prefixIcon: Icon(Icons.person),
                                              onChanged: (name) {
                                                signupPro.nameController.text =
                                                    name;
                                                signupPro.clientInfo.fullName =
                                                    name;
                                              },
                                              validator: (name) {
                                                if (name!.isEmpty) {
                                                  return "Please provide name.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // email
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Email Address",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.emailController,
                                              labelText: "e.g you@gmail.com",
                                              prefixIcon: Icon(Icons.mail),
                                              onChanged: (email) {
                                                signupPro.emailController.text =
                                                    email;
                                                signupPro.clientInfo.email =
                                                    email;
                                              },
                                              validator: (email) {
                                                if (email!.isEmpty) {
                                                  return "Please provide email.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // phone number
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Phone Number",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.phoneController,
                                              keyboardType: .number,
                                              labelText: "98XXXXXXXX",
                                              prefixIcon: Icon(Icons.phone),
                                              onChanged: (phone) {
                                                signupPro.phoneController.text =
                                                    phone;
                                                signupPro.clientInfo.phone =
                                                    phone;
                                              },
                                              validator: (phone) {
                                                if (phone!.isEmpty) {
                                                  return "Please provide phone.";
                                                }
                                                return null;
                                              },
                                            ),
                                          ],
                                        )
                                      : (signupPro.step == 1)
                                      ? Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Divider(
                                              thickness: 2,
                                              color: const Color.fromARGB(
                                                141,
                                                158,
                                                158,
                                                158,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            // password
                                            CustomText(
                                              dataStr: "Create Password",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.passwordController,
                                              labelText: "Min. 8 characters",
                                              obscureText: signupPro.isvisible,
                                              prefixIcon: Icon(Icons.lock),
                                              suffixIcon: IconButton(
                                                onPressed: () {
                                                  signupPro.visibility();
                                                },
                                                icon: Icon(
                                                  (signupPro.isvisible)
                                                      ? Icons.visibility
                                                      : Icons.visibility_off,
                                                ),
                                              ),
                                              onChanged: (password) {
                                                signupPro
                                                        .passwordController
                                                        .text =
                                                    password;
                                              },
                                              validator: (phone) {
                                                if (phone!.isEmpty) {
                                                  return "Please provide phone.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // confirm password
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Confirm Password",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.cpasswordController,
                                              labelText: "Min. 8 characters",
                                              obscureText: signupPro.isvisible,
                                              prefixIcon: Icon(Icons.lock),
                                              suffixIcon: IconButton(
                                                onPressed: () {
                                                  signupPro.visibility();
                                                },
                                                icon: Icon(
                                                  (signupPro.isvisible)
                                                      ? Icons.visibility
                                                      : Icons.visibility_off,
                                                ),
                                              ),
                                              onChanged: (password) {
                                                signupPro
                                                        .cpasswordController
                                                        .text =
                                                    password;
                                                if (signupPro
                                                        .passwordController
                                                        .text ==
                                                    signupPro
                                                        .cpasswordController
                                                        .text) {
                                                  signupPro
                                                          .clientInfo
                                                          .password =
                                                      password;
                                                }
                                              },
                                              validator: (password) {
                                                if (password!.isEmpty) {
                                                  return "Please provide password.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // Province
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Province",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomDropdownFormField<Provinces>(
                                              items: signupPro.provinceList,
                                              displayString: (p) =>
                                                  p.provinceName!,
                                              onChanged: (province) async {
                                                signupPro
                                                    .clearDistrictSelection();
                                                signupPro.province =
                                                    province!.provinceName;
                                                signupPro.clientInfo.province =
                                                    province.provinceName;
                                                await signupPro.getDistricts(
                                                  province.provinceId!,
                                                );
                                              },
                                              validator: (provinces) {
                                                if (provinces == null) {
                                                  return "Please select province";
                                                }
                                                return null;
                                              },
                                            ),

                                            // District
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "District",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomDropdownFormField<Districts>(
                                              value: signupPro.districtValue,
                                              items: signupPro.districtList,
                                              displayString: (d) =>
                                                  d.districtName!,
                                              onChanged: (district) async {
                                                setState(() {
                                                  signupPro.districtValue =
                                                      district;
                                                  signupPro.district =
                                                      district!.districtName;
                                                  signupPro
                                                          .clientInfo
                                                          .district =
                                                      district.districtName;
                                                });
                                              },
                                              validator: (provinces) {
                                                if (provinces == null) {
                                                  return "Please select province";
                                                }
                                                return null;
                                              },
                                            ),
                                          ],
                                        )
                                      : Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Divider(
                                              thickness: 2,
                                              color: const Color.fromARGB(
                                                141,
                                                158,
                                                158,
                                                158,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Profile Picture",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            Container(
                                              width: MediaQuery.of(
                                                context,
                                              ).size.width,

                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                border: Border.all(
                                                  color: Colors.grey,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  10.0,
                                                ),
                                                child: FormField<String>(
                                                  validator: (value) {
                                                    if (signupPro.result !=
                                                        "VALID") {
                                                      return signupPro.result ??
                                                          "Please upload a valid photo";
                                                    }
                                                    return null;
                                                  },
                                                  builder: (fieldState) => Column(
                                                    children: [
                                                      Row(
                                                        crossAxisAlignment:
                                                            .center,
                                                        children: [
                                                          Spacer(),
                                                          CustomButton(
                                                            onPressed: () {
                                                              signupPro
                                                                  .pickImageForDetection();
                                                            },
                                                            btnName:
                                                                "Upload Photo",
                                                            height: 20,
                                                            width: 160,
                                                          ),
                                                          Spacer(),
                                                        ],
                                                      ),
                                                      if (signupPro.result ==
                                                          "VALID")
                                                        SizedBox(
                                                          height: 100,
                                                          child: Image.file(
                                                            signupPro
                                                                .imagedetect!,
                                                          ),
                                                        ),
                                                      if (signupPro.result !=
                                                          null)
                                                        CustomText(
                                                          dataStr:
                                                              signupPro.result,
                                                          fontWeight: .bold,
                                                          fontSize: 14,
                                                          color:
                                                              (signupPro
                                                                      .result ==
                                                                  "VALID")
                                                              ? Colors.green
                                                              : Colors.red,
                                                        ),
                                                      if (fieldState.hasError)
                                                        Text(
                                                          fieldState.errorText!,
                                                          style:
                                                              const TextStyle(
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),

                                            // Title
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "Company Name",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.titleController,
                                              labelText: "e.g ABC",
                                              suffixIcon: Icon(Icons.business),
                                              onChanged: (title) {
                                                signupPro.titleController.text =
                                                    title;
                                                signupPro
                                                        .clientInfo
                                                        .companyName =
                                                    title;
                                              },
                                              validator: (title) {
                                                if (title!.isEmpty) {
                                                  return "Please provide company name.";
                                                }
                                                return null;
                                              },
                                            ),

                                            // Bio
                                            SizedBox(height: 10),
                                            CustomText(
                                              dataStr: "About Your Business",
                                              fontWeight: .w500,
                                              fontSize: 18,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 5),
                                            CustomTextformfield(
                                              controller:
                                                  signupPro.bioController,
                                              labelText:
                                                  "Hello, I am CEO of......",
                                              expands: false,
                                              maxLength: 500,
                                              maxLines: 5,
                                              textAlignVertical: .top,
                                              alignLabelWithHint: true,
                                              onChanged: (about) {
                                                signupPro.bioController.text =
                                                    about;
                                                signupPro.clientInfo.about =
                                                    about;
                                              },
                                              validator: (about) {
                                                if (about!.isEmpty) {
                                                  return "Please provide info about your company.";
                                                }
                                                return null;
                                              },
                                            ),
                                          ],
                                        ),
                                )
                              : Center(child: Text("Unidentified User")),
                          SizedBox(height: 20),
                          ((signupPro.step < 6 &&
                                      signupPro.role == "FREELANCER") ||
                                  (signupPro.step < 2 &&
                                      signupPro.role == "CLIENT"))
                              ? CustomButton(
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      if (signupPro.step < 6) {
                                        signupPro.updateStep();
                                      }
                                    }
                                  },
                                  btnName: "Next",
                                  width:
                                      MediaQuery.of(context).size.width * 0.85,
                                  height: 50,
                                )
                              : (signupPro.role == "FREELANCER" ||
                                    (signupPro.role == "CLIENT" &&
                                        signupPro.step == 2))
                              ? CustomButton(
                                  onPressed: () async {
                                    if (_formKey.currentState!.validate()) {
                                      await signupPro.registerUser();
                                      if (signupPro.status ==
                                          StatusUtil.success) {
                                        displaySnackBar(
                                          signupPro.successMsg!,
                                          context,
                                        );
                                        RoutesGenerator.navigateToPageWithoutStack(
                                          context,
                                          Routes.loginRoutes,
                                        );
                                      } else {
                                        displayErrorSnackBar(
                                          signupPro.errorMsg!,
                                          context,
                                        );
                                      }
                                    }
                                  },
                                  btnName: "Submit",
                                  width:
                                      MediaQuery.of(context).size.width * 0.85,
                                  height: 50,
                                )
                              : Container(),
                          SizedBox(height: 20),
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
