import 'package:flutter/material.dart';
import 'package:skillrift/cores/routes/routes.dart';
import 'package:skillrift/features/home_page/presentation/home_page.dart';
import 'package:skillrift/features/login_page/presentation/login_page.dart';
import 'package:skillrift/features/signup_page/presentation/signup_page.dart';
import 'package:skillrift/features/user_type_page/presentation/user_type_page.dart';

class RoutesGenerator {
  static void navigateToPage(
    BuildContext context,
    String route, {
    dynamic arguments,
  }) {
    Navigator.push(
      context,
      generateRoute(RouteSettings(name: route, arguments: arguments)),
    );
  }

  static void navigateToPageWithoutStack(
    BuildContext context,
    String route, {
    dynamic arguments,
  }) {
    Navigator.pushAndRemoveUntil(
      context,
      generateRoute(RouteSettings(name: route, arguments: arguments)),
      (route) => false,
    );
  }

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.loginRoutes:
        return MaterialPageRoute(builder: (_) => LoginPage());

      case Routes.homeRoutes:
        return MaterialPageRoute(builder: (_) => HomePage());

      case Routes.signupRoutes:
        return MaterialPageRoute(builder: (_) => SignupPage());

      case Routes.usertypeRoutes:
        return MaterialPageRoute(builder: (_) => UserTypePage());

      // case Routes.assignmentRoutes:
      //   return MaterialPageRoute(builder: (_) => Assignment());
      // case Routes.logBookRoutes:
      //   return MaterialPageRoute(builder: (_) => LogBook());
      // case Routes.postedlogBookRoutes:
      //   return MaterialPageRoute(builder: (_) => PostedLogbooks());
      // case Routes.postedAssignmentRoutes:
      //   return MaterialPageRoute(builder: (_) => PostedAssignment());
      // case Routes.editAssignmentRoutes:
      //   return MaterialPageRoute(builder: (_) => EditAssignment());
      // case Routes.attendanceRoutes:
      //   return MaterialPageRoute(builder: (_) => AttendancePage());
      // case Routes.chooseClassRoutes:
      //   return MaterialPageRoute(builder: (_) => ChooseFacultyPage());
      // case Routes.leaveRoutes:
      //   return MaterialPageRoute(builder: (_) => LeavePage());
      // case Routes.leaveHomeRoutes:
      //   return MaterialPageRoute(builder: (_) => LeaveHomepage());
      // case Routes.semesterPlanRoutes:
      //   return MaterialPageRoute(builder: (_) => SemesterPlanningPage());
      // case Routes.kycRoutes:
      //   return MaterialPageRoute(builder: (_) => Kyc());
      // case Routes.kycFormRoute:
      //   return MaterialPageRoute(builder: (_) => KycForm());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
