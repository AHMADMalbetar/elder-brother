// GENERATED CODE - DO NOT MODIFY BY HAND

import 'package:flutter/material.dart';
import 'package:elder_brother/features/auth/view/login_screen.dart';
import 'package:elder_brother/features/auth/view/register_screen.dart';
import 'package:elder_brother/features/auth/view/splash_screen.dart';
import 'package:elder_brother/features/auth/view/verification_screen.dart';
import 'package:elder_brother/features/courses/view/course_details_screen.dart';
import 'package:elder_brother/features/courses/view/course_video_player_screen.dart';
import 'package:elder_brother/features/courses/view/courses_screen.dart';
import 'package:elder_brother/features/home/view/subjects_screen.dart';
import 'package:elder_brother/features/main/view/screens/main_screen.dart';

class GeneratedAppRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case '/login':
        return MaterialPageRoute(
          builder: (_) => LoginScreen(),
          settings: settings,
        );
      case '/register':
        return MaterialPageRoute(
          builder: (_) => RegisterScreen(),
          settings: settings,
        );
      case '/splash':
        return MaterialPageRoute(
          builder: (_) => SplashScreen(),
          settings: settings,
        );
      case '/verification':
        return MaterialPageRoute(
          builder: (_) => VerificationScreen(),
          settings: settings,
        );
      case '/course-details':
        if (args is CourseDetailsScreenParam?) {
          return MaterialPageRoute(
            builder: (_) => CourseDetailsScreen(param: args),
            settings: settings,
          );
        }
        return _errorRoute(settings);
      case '/course-video-player':
        if (args is CourseVideoPlayerParam?) {
          return MaterialPageRoute(
            builder: (_) => CourseVideoPlayerScreen(param: args),
            settings: settings,
          );
        }
        return _errorRoute(settings);
      case '/courses':
        return MaterialPageRoute(
          builder: (_) => CoursesScreen(),
          settings: settings,
        );
      case '/subjects':
        if (args is SubjectsScreenParam?) {
          return MaterialPageRoute(
            builder: (_) => SubjectsScreen(param: args),
            settings: settings,
          );
        }
        return _errorRoute(settings);
      case '/main':
        return MaterialPageRoute(
          builder: (_) => MainScreen(),
          settings: settings,
        );

    }

    return null;
  }

  static Route<dynamic> _errorRoute(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (_) => const Scaffold(
        body: Center(child: Text('Route Error')),
      ),
      settings: settings,
    );
  }
}
