import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/home_screen.dart';
import '../screens/explore_rhoddi_screen.dart';
import '../screens/login_screen.dart';
import '../screens/social_login_screen.dart';
import '../screens/phone_login_screen.dart';
import '../screens/otp_option_screen.dart';
import '../screens/confirm_account_screen.dart';
import '../screens/otp_error_screen.dart';
import '../screens/finish_signup_screen.dart';
import '../screens/add_photo_screen.dart';
import '../screens/welcome_back_login_screen.dart';
import '../screens/email_signup_screen.dart';
import '../screens/enable_location_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String explore = '/explore';
  static const String login = '/login';
  static const String socialLogin = '/social-login';
  static const String phoneLogin = '/phone-login';
  static const String otpOption = '/otp-option';
  static const String confirmAccount = '/confirm-account';
  static const String otpError = '/otp-error';
  static const String finishSignup = '/finish-signup';
  static const String addPhoto = '/add-photo';
  static const String welcomeBackLogin = '/welcome-back-login';
  static const String emailSignup = '/email-signup';
  static const String enableLocation = '/enable-location';
  
  static Map<String, WidgetBuilder> get routes => {
    splash: (context) => const SplashScreen(),
    home: (context) => const HomeScreen(),
    explore: (context) => const ExploreRhoddiScreen(),
    login: (context) => const LoginScreen(),
    socialLogin: (context) => const SocialLoginScreen(),
    phoneLogin: (context) => const PhoneLoginScreen(),
    // Note: OtpOptionScreen, ConfirmAccountScreen, OtpErrorScreen, FinishSignupScreen, and AddPhotoScreen require parameters, so they're handled via Navigator.push
  };
  
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (context) => const SplashScreen());
      case home:
        return MaterialPageRoute(builder: (context) => const HomeScreen());
      case explore:
        return MaterialPageRoute(builder: (context) => const ExploreRhoddiScreen());
      case login:
        return MaterialPageRoute(builder: (context) => const LoginScreen());
      case socialLogin:
        return MaterialPageRoute(builder: (context) => const SocialLoginScreen());
      case phoneLogin:
        return MaterialPageRoute(builder: (context) => const PhoneLoginScreen());
      default:
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(
              child: Text('Page not found'),
            ),
          ),
        );
    }
  }
}