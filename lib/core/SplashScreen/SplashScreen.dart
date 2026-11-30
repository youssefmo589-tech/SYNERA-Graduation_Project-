import 'package:flutter/material.dart';
import 'package:synera_graduation_project/Custome_Widgets/TitleWidget.dart';

import '../AppRoutes/AppRouteName/AppRouteName.dart';
import '../Theme/AppColors/AppColors.dart';
import '../gen/assets.gen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;


  @override
  void initState() {
    super.initState();

    controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 4));


    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRouteName.login,
              (route) => false,
        );
      }
    });

    controller.forward();

  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
        body: Stack(
          children: [
            Image.asset(
              Assets.images.splashBackground.path,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 56),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 7,
                    children: [
                      Assets.images.logoMark.image(width: 57, height: 63),
                      Assets.images.wordmarkYNERA.image(width: 200, height: 35),
                    ],
                  ),


                ],
              ),
            ),
            Positioned(
                right: 0,
                left: 0,
                bottom: 138,

                child: TitleWidget(
                  flex: 2,
                  title1: "Collective Intelligence.",
                  title2: "Individualized Finance.",)

            ),
            Positioned(
                bottom: 56,
                right: 85,
                left: 85,


                child: AnimatedBuilder(
                  animation: controller,
                  builder: (context, child) {
                    return LinearProgressIndicator(
                      value: controller.value,
                      backgroundColor: AppColors.lightblue,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.grey),

                    );
                  },


                )

            )
          ],
        )
    );
  }
}
