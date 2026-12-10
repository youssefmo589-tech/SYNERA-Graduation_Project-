import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:synera_graduation_project/Custome_Widgets/animatedContainer.dart';

import '../../../../core/Theme/AppColors/AppColors.dart';
import '../../../../core/gen/assets.gen.dart';

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  Widget build(BuildContext context) {
    final theme = Theme
        .of(context)
        .textTheme;

    return Scaffold(
        body: Stack(children: [
          Positioned(
              right: 0, top: 0,
              child: Assets.images.lavenderAmbientLight.image()),
          Positioned(
              left: 0, bottom: 0,
              child: Assets.images.silverAmbientLight.image()
          ),

          Positioned.fill(child: SafeArea(child:
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SingleChildScrollView(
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

                  Text("Financial analysis", style: theme.titleLarge?.copyWith(
                      color: AppColors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w700)),
                  SizedBox(height: 4,),

                  Text("Understand where your money goes.",
                      style: theme.titleSmall?.copyWith(
                          color: AppColors.lightgrey,
                          fontSize: 12,
                          fontWeight: FontWeight.w400)),


                  SizedBox(height: 21,),

                  Column(
                    spacing: 14,
                    children: [
                      Container(

                        width: double.infinity,
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0xD9353A55),
                                Color(0xF2151724)
                              ],
                            ),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                                color: AppColors.containerBorderColor, width: 1)


                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 18),
                          child: Column(
                            spacing: 14,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .spaceBetween,
                                children: [
                                  Text("TOTAL SPENDING",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10),),
                                  Text("Nov 2026",
                                    style: theme.titleSmall?.copyWith(
                                      color: AppColors.lightgrey,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,),),

                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .spaceBetween,
                                children: [
                                  Text("EGP 19,000",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 27),),
                                  Text("↓ 9.5% vs Oct",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgreen,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600),),
                                ],
                              ),

                            ],
                          ),
                        ),
                      ),

                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0xD9353A55),
                                Color(0xF2151724)
                              ],
                            ),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                                color: AppColors.containerBorderColor, width: 1)

                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 18),
                          child: Column(
                            spacing: 16,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Where your money goes",
                                style: theme.titleLarge?.copyWith(
                                    color: AppColors.lightgrey, fontSize: 16),),


                              Row(
                                children: [
                                  Expanded(
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        SizedBox(
                                          height: 106,
                                          width: 106,
                                          child: PieChart(
                                            PieChartData(
                                              sectionsSpace: 4,
                                              centerSpaceRadius: 60,
                                              sections: [
                                                PieChartSectionData(
                                                  radius: 15,
                                                  color: Color(0xFFC9D1F0),
                                                  value: 40,
                                                  showTitle: false,
                                                ),
                                                PieChartSectionData(
                                                  radius: 15,
                                                  color: Color(0xFF8995C5),
                                                  value: 25,
                                                  showTitle: false,
                                                ),
                                                PieChartSectionData(
                                                  radius: 15,
                                                  color: Color(0xFF677097),
                                                  value: 15,
                                                  showTitle: false,
                                                ),
                                                PieChartSectionData(
                                                  radius: 15,
                                                  color: Color(0xFF465369),
                                                  value: 20,
                                                  showTitle: false,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text("4",
                                              style: theme.titleLarge?.copyWith(
                                                  color: AppColors.white,
                                                  fontSize: 23),),
                                            Text("Categories",
                                                style: theme.titleSmall
                                                    ?.copyWith(
                                                    color: AppColors.lightgrey,
                                                    fontSize: 11)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(width: 28),

                                  Expanded(
                                    child: Column(
                                      spacing: 15,
                                      crossAxisAlignment: CrossAxisAlignment
                                          .start,
                                      children: [

                                        Row(
                                          spacing: 9,
                                          children: [
                                            CircleAvatar(
                                              radius: 3,
                                              backgroundColor: Color(
                                                  0xFFC9D1F0),

                                            ),
                                            Column(
                                              children: [
                                                Text("Housing",
                                                  style: theme.titleSmall
                                                      ?.copyWith(
                                                      color: AppColors
                                                          .lightgrey,
                                                      fontSize: 11),),
                                                Text("7,600 · 40%",
                                                  style: theme.titleLarge
                                                      ?.copyWith(
                                                      color: AppColors.white,
                                                      fontSize: 10),),

                                              ],
                                            )
                                          ],
                                        ),


                                        Row(
                                          spacing: 9,
                                          children: [

                                            CircleAvatar(
                                              radius: 3,
                                              backgroundColor: Color(
                                                  0xFF8995C5),
                                            ),

                                            Column(
                                              children: [
                                                Text("Groceries",
                                                    style: theme.titleSmall
                                                        ?.copyWith(
                                                        color: AppColors
                                                            .lightgrey,
                                                        fontSize: 11)),
                                                Text("4,750 · 25%",
                                                  style: theme.titleLarge
                                                      ?.copyWith(
                                                      color: AppColors.white,
                                                      fontSize: 10),),

                                              ],
                                            )
                                          ],
                                        ),

                                        Row(
                                          spacing: 9,
                                          children: [


                                            CircleAvatar(
                                              radius: 3,
                                              backgroundColor: Color(
                                                  0xFF677097),

                                            ),
                                            Column(
                                              children: [
                                                Text("Transport",
                                                    style: theme.titleSmall
                                                        ?.copyWith(
                                                        color: AppColors
                                                            .lightgrey,
                                                        fontSize: 11)),
                                                Text("2,850 · 15%",
                                                  style: theme.titleLarge
                                                      ?.copyWith(
                                                      color: AppColors.white,
                                                      fontSize: 10),),
                                              ],
                                            )

                                          ],),


                                        Row(
                                          spacing: 9,
                                          children: [

                                            CircleAvatar(
                                              radius: 3,
                                              backgroundColor: Color(
                                                  0xFF465369),
                                            ),
                                            Column(
                                              children: [
                                                Text("Lifestyle",
                                                    style: theme.titleSmall
                                                        ?.copyWith(
                                                        color: AppColors
                                                            .lightgrey,
                                                        fontSize: 11)),
                                                Text("3,800 · 20%",
                                                  style: theme.titleLarge
                                                      ?.copyWith(
                                                      color: AppColors.white,
                                                      fontSize: 10),),
                                              ],


                                            )
                                          ],
                                        )


                                      ],
                                    ),
                                  ),
                                ],
                              ),


                              Text("Amounts in EGP · Based on 86 transactions",
                                style: theme.titleSmall?.copyWith(
                                  color: AppColors.lightgrey,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,),),


                            ],
                          ),
                        ),
                      ),

                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                              color: AppColors.containerBorderColor, width: 1),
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
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text("Spending over time",
                                style: theme.titleLarge?.copyWith(
                                    color: AppColors.white, fontSize: 16),),
                              SizedBox(height: 4,),
                              Text("Last 6 months",
                                style: theme.titleLarge?.copyWith(
                                    color: AppColors.lightgrey, fontSize: 10),),
                              SizedBox(height: 19,),
                              SizedBox(
                                height: 140,
                                width: double.infinity,
                                child: Stack(
                                  children: [
                                    Column(
                                      spacing: 32,
                                      children: [
                                        Row(
                                          children: [
                                            Text("24k",
                                              style: theme.titleSmall?.copyWith(
                                                  color: AppColors.lightgrey,
                                                  fontSize: 10),),
                                            Expanded(child: Divider(indent: 20,
                                              endIndent: 20,
                                              color: AppColors
                                                  .containerBorderColor,
                                              thickness: 1,
                                              height: 1,)),

                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text("18k",
                                              style: theme.titleSmall?.copyWith(
                                                  color: AppColors.lightgrey,
                                                  fontSize: 10),),
                                            Expanded(child: Divider(indent: 20,
                                              endIndent: 20,
                                              color: AppColors
                                                  .containerBorderColor,
                                              thickness: 1,
                                              height: 1,)),

                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text("12k",
                                              style: theme.titleSmall?.copyWith(
                                                  color: AppColors.lightgrey,
                                                  fontSize: 10),),
                                            Expanded(child: Divider(indent: 20,
                                              endIndent: 20,
                                              color: AppColors
                                                  .containerBorderColor,
                                              thickness: 1,
                                              height: 1,)),

                                          ],
                                        ),

                                      ],
                                    ),

                                    Positioned(
                                      left: 65,
                                      right: 20,
                                      top: 0,
                                      bottom: 0,
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment
                                            .end,
                                        mainAxisAlignment: MainAxisAlignment
                                            .spaceAround,
                                        children: List.generate(6, (index) {
                                          final values = [
                                            22.0,
                                            20.0,
                                            21.7,
                                            19.5,
                                            20.8,
                                            18.5
                                          ];
                                          final months = [
                                            'jun',
                                            'jul',
                                            'aug',
                                            'sep',
                                            'oct',
                                            'nov'
                                          ];

                                          double barHeight = ((values[index] -
                                              12) / 12) * 140;

                                          return Column(
                                            mainAxisAlignment: MainAxisAlignment
                                                .end,
                                            children: [
                                              AniContainer(
                                                values: values,
                                                barHeight: barHeight,
                                              ),
                                              const SizedBox(height: 5),
                                              Text(
                                                months[index],
                                                style: theme.titleSmall
                                                    ?.copyWith(
                                                  color: AppColors.lightgrey,
                                                  fontSize: 10,
                                                ),
                                              ),
                                            ],
                                          );
                                        }),
                                      ),
                                    ),


                                  ],
                                ),
                              ),




                            ],
                          ),
                        ),
                      ),


                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                              color: AppColors.containerBorderColor),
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
                            spacing: 16,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .spaceBetween,
                                children: [
                                  Text("TOP CATEGORY",
                                      style: theme.titleLarge?.copyWith(
                                          color: AppColors.lightgrey,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700)),
                                  Text("EGP 7,600",
                                      style: theme.titleLarge?.copyWith(
                                          color: AppColors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700)),


                                ],),
                              Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .spaceBetween,
                                children: [
                                  Text("Housing",
                                      style: theme.titleLarge?.copyWith(
                                          color: AppColors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w700)),
                                  Text("40% of all spending",
                                      style: theme.titleLarge?.copyWith(
                                          color: AppColors.lightgrey,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700)),


                                ],)
                            ],
                          ),
                        ),

                      ),

                      Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                                color: AppColors.containerBorderColor),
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Your month at a glance",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700)),
                                SizedBox(height: 8,),
                                Text(
                                  "86 transactions analyzed. Recurring bills stayed steady, while discretionary spending fell.",
                                  style: theme.titleLarge?.copyWith(
                                      color: AppColors.lightgrey,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400),)
                              ],
                            ),
                          )
                      ),


                    ],

                  )


                ],),
            ),
          )

          )
          )


        ],)
    );
  }
}