import 'package:flutter/material.dart';
import 'package:synera_graduation_project/Features/SignIn/presentation/LoginScreen.dart';
import 'package:synera_graduation_project/core/SplashScreen/SplashScreen.dart';

import '../../../Features/LayoutView/presentation/homeScreen/LoanRecommendationPage/LoanRecommendationPage.dart';
import '../../../Features/LayoutView/presentation/layoutViewScreen/LayoutView.dart';
import '../AppRouteName/AppRouteName.dart';

class AppConfig {
  static Route<dynamic>? onGenerativeRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRouteName.initial:
        return MaterialPageRoute(builder: (context) => SplashScreen());

      case AppRouteName.login:
        return MaterialPageRoute(builder: (context) => LoginScreen());

      case AppRouteName.LayoutView:
        return MaterialPageRoute(builder: (context) => LayoutView());

      case AppRouteName.LoanRecommendationPage:
        return MaterialPageRoute(
            builder: (context) => LoanRecommendationPage());




    }
    return null;
  }
}
