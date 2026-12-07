import 'package:flutter/material.dart';
import 'package:synera_graduation_project/Custome_Widgets/ButtonWidget.dart';
import 'package:synera_graduation_project/Custome_Widgets/ISIContainerWidget.dart';

import '../../../../Custome_Widgets/BankContainerWidget.dart';
import '../../../../core/Theme/AppColors/AppColors.dart';
import '../../../../core/gen/assets.gen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  List<String>title1 = ["Income", "Savings", "Debt / income"];

  List<String>title2 = ["25,000", "6,000", "28%"];


  List<String>title3 = ["EGP / month", "24% of income", "Within target"];



  Widget build(BuildContext context) {
    final theme = Theme
        .of(context)
        .textTheme;
    return Scaffold(
      body:

      Stack(
        children: [
          Positioned(
              right: 0, top: 0,
              child: Assets.images.lavenderAmbientLight.image()),
          Positioned(
              left: 0, bottom: 0,
              child: Assets.images.silverAmbientLight.image()
          ),

          Positioned.fill(
            child: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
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
                      Text("Good morning, Youssef",
                        style: theme.titleLarge?.copyWith(
                            color: AppColors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w700),),
                      SizedBox(height: 8,),
                      Text("Your money, in perspective.",
                        style: theme.titleSmall?.copyWith(
                            color: AppColors.lightgrey,
                            fontSize: 12,
                            fontWeight: FontWeight.w400),),
                      SizedBox(height: 21,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 14,
                        children: [
                          Container(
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
                                    color: AppColors.containerBorderColor,
                                    width: 1)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                spacing: 16,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .spaceBetween,
                                    children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment
                                          .start,
                                      children: [
                                        Text("FINANCIAL HEALTH",
                                          style: theme.titleLarge?.copyWith(
                                              color: AppColors.lightgrey,
                                              fontSize: 10),),
                                        SizedBox(height: 10,),
                                        Text("Looking healthy",
                                          style: theme.titleLarge?.copyWith(
                                              color: AppColors.white,
                                              fontSize: 21,
                                              fontWeight: FontWeight.w700),),
                                        SizedBox(height: 4,),
                                        Text("Your habits are paying off.",
                                          style: theme.titleSmall?.copyWith(
                                              color: AppColors.lightgrey,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400),),
                                        SizedBox(height: 13,),
                                        Text("+6 pts this month",
                                          style: theme.titleSmall?.copyWith(
                                              color: AppColors.lightgreen,
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600),),


                                      ],
                                    ),

                                      SizedBox(
                                        width: 92,
                                        height: 92,
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            const SizedBox(
                                              width: 92,
                                              height: 92,
                                              child: CircularProgressIndicator(
                                                value: 0.78,
                                                strokeWidth: 10,
                                                backgroundColor: AppColors
                                                    .bottombarbackground,
                                                valueColor: AlwaysStoppedAnimation<
                                                    Color>(Colors.white),
                                                strokeCap: StrokeCap.round,
                                              ),
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: const [
                                                Text(
                                                  '78',
                                                  style: TextStyle(
                                                    fontSize: 30,
                                                    fontWeight: FontWeight.bold,
                                                    color: AppColors.white,
                                                    height: 1.0,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  'of 100',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: AppColors.lightgrey,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      )


                                  ],),

                                  Divider(color: AppColors.containerBorderColor,
                                    thickness: 1,),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .spaceBetween,
                                    children: [
                                      Text("AI segment",
                                        style: theme.titleSmall?.copyWith(
                                            color: AppColors.lightgrey,
                                            fontSize: 11),),
                                      Text("Balanced planner",
                                        style: theme.titleLarge?.copyWith(
                                            color: AppColors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600),)

                                    ],),

                                ],
                              ),
                            ),
                          ),

                          Row(
                            spacing: 8,
                            children: [
                              Expanded(child: ISIContainerWidget(
                                  title1: title1[0],
                                  title2: title2[0],
                                  title3: title3[0])),
                              Expanded(child: ISIContainerWidget(
                                  title1: title1[1],
                                  title2: title2[1],
                                  title3: title3[1])),

                              Expanded(child: ISIContainerWidget(
                                  title1: title1[2],
                                  title2: title2[2],
                                  title3: title3[2])),


                            ],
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
                                    color: AppColors.containerBorderColor,
                                    width: 1)

                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("✧  YOUR AI INSIGHT",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700),),
                                  SizedBox(height: 9,),
                                  Text("You saved 12% more.",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.white,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700),),
                                  SizedBox(height: 6,),
                                  Text(
                                    "Your savings rose from EGP 5,357 to EGP 6,000. Keep the momentum going.",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700),
                                    textAlign: TextAlign.start,),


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
                                    color: AppColors.containerBorderColor,
                                    width: 1)

                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("A loan that fits your life",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.white,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700),),
                                  SizedBox(height: 4,),
                                  Text(
                                    "Based on your current financial profile",
                                    style: theme.titleSmall?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w400),),
                                  SizedBox(height: 9,),
                                  Text("Up to EGP 120,000",
                                    style: theme.titleLarge?.copyWith(
                                        color: AppColors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w700),
                                    textAlign: TextAlign.start,),
                                  SizedBox(height: 16,),

                                  ButtonWidget(
                                      title: "Explore loan recommendations",
                                      height: 40)


                                ],
                              ),
                            ),
                          ),

                          Text("Illustrative profile · Updated 1 Nov 2026",
                              style: theme.titleSmall?.copyWith(
                                  color: AppColors.lightgrey, fontSize: 10))


                        ],
                      ),

                      SizedBox(height: 48,),
                      Text("CONNECTED TO CIB · 4 PARTICIPATING BANKS",
                          style: theme.titleLarge?.copyWith(
                              color: AppColors.lightgrey, fontSize: 10)),
                      SizedBox(height: 10,),
                      Row(
                        spacing: 10,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: BankContainerWidget(
                              image: "assets/images/CIB official logo.png")),
                          Expanded(child: BankContainerWidget(
                              image: "assets/images/surface1.png")),
                          Expanded(child: BankContainerWidget(
                              image: "assets/images/Banque Misr official logo.png")),
                          Expanded(child: BankContainerWidget(
                              image: "assets/images/Banque du Caire official logo.png")),


                        ],
                      )


                    ],
                  ),
                ),
              ),
            ),
          )


        ],
      ),
        
        
        

    );
  }
}