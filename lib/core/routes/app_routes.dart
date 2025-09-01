import 'package:flutter/material.dart';
import 'package:movies_app/core/routes/page_routes_name.dart';

import '../../modules/authentication/pages/forget_password_view.dart';
import '../../modules/authentication/pages/login_view.dart';
import '../../modules/authentication/pages/register_view.dart';
import '../../modules/on_boarding/view/on_boarding_view.dart';
import '../../modules/splash/splash_view.dart';

abstract class AppRoutes{

  static Route<dynamic> onGenerateRoutes(RouteSettings settings){
    switch(settings.name){
      case PageRoutesName.initial:
        return MaterialPageRoute(builder: (_)=> const SplashView(), settings: settings);
      case PageRoutesName.onBoarding:
        return MaterialPageRoute(builder: (_)=> const OnBoardingView(), settings: settings);
      case PageRoutesName.login:
        return MaterialPageRoute(builder: (_)=> const LoginView(), settings: settings);
      case PageRoutesName.register:
        return MaterialPageRoute(builder: (_)=> const RegisterView(), settings: settings);
      case PageRoutesName.forgetPassword:
        return MaterialPageRoute(builder: (_)=> const ForgetPasswordView(), settings: settings);
      // case PageRoutesName.layout:
      //   return MaterialPageRoute(builder: (_)=> const LayoutView(), settings: settings);
      default:
        return MaterialPageRoute(builder: (_)=> const SplashView(), settings: settings);

    }
  }
}