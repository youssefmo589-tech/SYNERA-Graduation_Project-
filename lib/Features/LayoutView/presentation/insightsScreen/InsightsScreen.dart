import 'package:flutter/material.dart';

import '../../../../core/Theme/AppColors/AppColors.dart';
import '../../../../core/gen/assets.gen.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  Widget build(BuildContext context) {
    final theme = Theme
        .of(context)
        .textTheme;

    return Scaffold(
        body: Stack(
          children: [
            Positioned(
                right: 0, top: 0,
                child: Assets.images.lavenderAmbientLight.image()),
            Positioned(
                left: 0, bottom: 0,
                child: Assets.images.silverAmbientLight.image()
            ),
            Positioned.fill(child:
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: 12, horizontal: 16),
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Assets.images.logoMark.image(width: 23.67053985595703,
                              height: 26.644237518310547),
                          SizedBox(width: 6,),
                          Assets.images.wordmarkYNERA.image(
                              width: 111.83999633789062,
                              height: 16.31999969482422),
                          Spacer(),
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.ContainerBankColor,
                              borderRadius: BorderRadius.circular(9),

                            ),
                            child: Padding(
                                padding: const EdgeInsets.all(6),
                                child: Assets.images.cIBOfficialLogo.image(
                                    width: 38, height: 15.231667518615723)),


                          ),

                          SizedBox(width: 30,),

                          Assets.icons.notificationicon.svg(),

                        ],
                      ),

                      SizedBox(height: 20,),

                      Text("AI insights", style: theme.titleLarge?.copyWith(
                          color: AppColors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700)),
                      SizedBox(height: 4,),

                      Text("A clearer picture, powered by AI.",
                          style: theme.titleSmall?.copyWith(
                              color: AppColors.lightgrey,
                              fontSize: 12,
                              fontWeight: FontWeight.w400)),


                      SizedBox(height: 21,),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 14,
                        children: [
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                  color: AppColors.containerBorderColor,
                                  width: 1),
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color(0xD9353A55),
                                  Color(0xF2151724)
                                ],
                              ),

                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                spacing: 10,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("YOUR CUSTOMER SEGMENT",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10),),
                                  Text("Balanced planner",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.white, fontSize: 23),),

                                  Text(
                                    "You balance everyday spending with regular saving and manageable borrowing.",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10),),
                                  Text("Based on 6 months of account activity",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10),),


                                ],
                              ),
                            ),
                          ),


                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                  color: AppColors.containerBorderColor,
                                  width: 1),
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color(0xD9353A55),
                                  Color(0xF2151724)
                                ],
                              ),

                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                spacing: 10,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    spacing: 5,
                                    children: [
                                      Text("01",
                                        style: theme.titleLarge?.copyWith(
                                            color: AppColors.lightgreen,
                                            fontSize: 10),),
                                      Text("SAVINGS HABITS",
                                        style: theme.titleLarge?.copyWith(
                                            color: AppColors.lightgreen,
                                            fontSize: 10),),
                                    ],
                                  ),
                                  Text("Your consistency is growing",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.white, fontSize: 16),),

                                  Text(
                                    "Savings reached EGP 6,000 this month, up 12% from last month.",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10),),


                                ],
                              ),
                            ),
                          ),

                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                  color: AppColors.containerBorderColor,
                                  width: 1),
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color(0xD9353A55),
                                  Color(0xF2151724)
                                ],
                              ),

                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                spacing: 10,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    spacing: 5,
                                    children: [
                                      Text("02",
                                        style: theme.titleLarge?.copyWith(
                                            color: Color(0xFFC9D1F0),
                                            fontSize: 10),),
                                      Text("SAVINGS HABITS",
                                        style: theme.titleLarge?.copyWith(
                                            color: Color(0xFFC9D1F0),
                                            fontSize: 10),),
                                    ],
                                  ),
                                  Text("You’re spending more mindfully",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.white, fontSize: 16),),

                                  Text(
                                    "Monthly spending fell 9.5%. Housing remains your largest expense at 40%.",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10),),


                                ],
                              ),
                            ),
                          ),


                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                  color: AppColors.containerBorderColor,
                                  width: 1),
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color(0xD9353A55),
                                  Color(0xF2151724)
                                ],
                              ),

                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                spacing: 10,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    spacing: 5,
                                    children: [
                                      Text("03",
                                        style: theme.titleLarge?.copyWith(
                                            color: Color(0xFFD6BF95),
                                            fontSize: 10),),
                                      Text("BORROWING CAPACITY",
                                        style: theme.titleLarge?.copyWith(
                                            color: Color(0xFFD6BF95),
                                            fontSize: 10),),
                                    ],
                                  ),
                                  Text("Keep repayments comfortable",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.white, fontSize: 16),),

                                  Text(
                                    "Your debt-to-income ratio is 28%. Leave room in your budget before taking a new loan.",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10),),


                                ],
                              ),
                            ),
                          ),

                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                  color: AppColors.containerBorderColor,
                                  width: 1),
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color(0xD9353A55),
                                  Color(0xF2151724)
                                ],
                              ),

                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                spacing: 10,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Smarter together. Private by design.",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.white, fontSize: 13),),

                                  Text(
                                    "SYNERA learns from shared model updates across 4 banks. Your raw transactions stay with your bank.",
                                    style: theme.titleSmall?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 12),),

                                  Text("AI-powered · Federated learning",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10),),


                                ],
                              ),
                            ),
                          ),


                          Text(
                            "AI guidance is informational, not financial advice.",
                            style: theme.titleSmall?.copyWith(
                                color: AppColors.lightgrey, fontSize: 12),),


                        ],
                      )
                    ],
                  ),
                ),
              ),
            )

            ),

          ],
        )
    );
  }
}