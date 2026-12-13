import 'package:flutter/material.dart';

import '../../../../core/Theme/AppColors/AppColors.dart';
import '../../../../core/gen/assets.gen.dart';

class Healthscreen extends StatefulWidget {
  const Healthscreen({super.key});

  @override
  State<Healthscreen> createState() => _HealthscreenState();
}

class _HealthscreenState extends State<Healthscreen> {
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
          Positioned.fill(child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SafeArea(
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
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 14,
                              children: [
                                Text("YOUR FINANCIAL HEALTH SCORE",
                                  style: theme.titleLarge?.copyWith(
                                      color: AppColors.lightgrey,
                                      fontSize: 10),),
                                Row(

                                  children: [
                                    Text("78",
                                      style: theme.titleLarge?.copyWith(
                                          color: AppColors.white,
                                          fontSize: 46,
                                          fontWeight: FontWeight.w700),),
                                    SizedBox(width: 11,),
                                    Text("/100",
                                      style: theme.titleSmall?.copyWith(
                                          color: AppColors.lightgrey,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400),),
                                    Spacer(),
                                    Text("Health",
                                      style: theme.titleSmall?.copyWith(
                                          color: AppColors.lightgreen,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700),),

                                  ],),

                                LinearProgressIndicator(
                                  value: 0.78,
                                  backgroundColor: AppColors.lightblue,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.grey),
                                  borderRadius: BorderRadius.circular(3),

                                ),

                                Row(children: [

                                  Text("Needs Attention",
                                    style: theme.titleSmall?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w400),),
                                  Spacer(),
                                  Text("Excellent",
                                    style: theme.titleSmall?.copyWith(
                                        color: AppColors.lightgrey,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w400),),


                                ],)


                              ],),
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
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              spacing: 8,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [


                                Text("What shapes your score",
                                  style: theme.titleLarge?.copyWith(
                                    color: AppColors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,),)
                                ,
                                SizedBox(height: 14,),

                                Column(

                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        Text("Savings rate",
                                          style: theme.titleLarge?.copyWith(
                                            color: AppColors.white,
                                            fontSize: 11,),),
                                        Text("24%",
                                          style: theme.titleLarge?.copyWith(
                                            color: Color(0xFFC9D1F0),
                                            fontSize: 11,),),

                                      ],),
                                    SizedBox(height: 9,),
                                    Container(
                                      color: Colors.transparent,
                                      constraints: BoxConstraints(
                                        maxWidth: MediaQuery
                                            .of(context)
                                            .size
                                            .width * 0.7,

                                      ),
                                      child: LinearProgressIndicator(
                                        value: 0.24,
                                        backgroundColor: AppColors.lightblue,
                                        valueColor: AlwaysStoppedAnimation<
                                            Color>(
                                            AppColors.grey),
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                    ),
                                    SizedBox(height: 4,),
                                    Text("Target ≥ 20%",
                                      style: theme.titleSmall?.copyWith(
                                        color: AppColors.lightgrey,),)
                                  ],
                                ),

                                Column(

                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        Text("Debt-to-income",
                                          style: theme.titleLarge?.copyWith(
                                            color: AppColors.white,
                                            fontSize: 11,),),
                                        Text("28%",
                                          style: theme.titleLarge?.copyWith(
                                            color: Color(0xFFB6DCCB),
                                            fontSize: 11,),),

                                      ],),
                                    SizedBox(height: 9,),
                                    Container(
                                      color: Colors.transparent,
                                      constraints: BoxConstraints(
                                        maxWidth: MediaQuery
                                            .of(context)
                                            .size
                                            .width * 0.7,

                                      ),
                                      child: LinearProgressIndicator(
                                        value: 0.28,
                                        backgroundColor: AppColors.lightblue,
                                        valueColor: AlwaysStoppedAnimation<
                                            Color>(
                                            Color(0xFFB6DCCB)),
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                    ),
                                    SizedBox(height: 4,),
                                    Text("Target < 35%",
                                      style: theme.titleSmall?.copyWith(
                                        color: AppColors.lightgrey,),)
                                  ],
                                ),

                                Column(

                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        Text("Income stability",
                                          style: theme.titleLarge?.copyWith(
                                            color: AppColors.white,
                                            fontSize: 11,),),
                                        Text("High",
                                          style: theme.titleLarge?.copyWith(
                                            color: Color(0xFFC9D1F0),
                                            fontSize: 11,),),

                                      ],),
                                    SizedBox(height: 9,),
                                    Container(
                                      color: Colors.transparent,
                                      constraints: BoxConstraints(
                                        maxWidth: MediaQuery
                                            .of(context)
                                            .size
                                            .width * 0.7,

                                      ),
                                      child: LinearProgressIndicator(
                                        value: 0.90,
                                        backgroundColor: AppColors.lightblue,
                                        valueColor: AlwaysStoppedAnimation<
                                            Color>(
                                            AppColors.grey),
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                    ),
                                    SizedBox(height: 4,),
                                    Text("6 regular salary deposits",
                                      style: theme.titleSmall?.copyWith(
                                        color: AppColors.lightgrey,),)
                                  ],
                                ),


                                Column(

                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        Text("Emergency fund",
                                          style: theme.titleLarge?.copyWith(
                                            color: AppColors.white,
                                            fontSize: 11,),),
                                        Text("1.8 months",
                                          style: theme.titleLarge?.copyWith(
                                            color: Color(0xFFD6BF95),
                                            fontSize: 11,),),

                                      ],),
                                    SizedBox(height: 9,),
                                    Container(
                                      color: Colors.transparent,
                                      constraints: BoxConstraints(
                                        maxWidth: MediaQuery
                                            .of(context)
                                            .size
                                            .width * 0.7,

                                      ),
                                      child: LinearProgressIndicator(
                                        value: 0.24,
                                        backgroundColor: AppColors.lightblue,
                                        valueColor: AlwaysStoppedAnimation<
                                            Color>(
                                            Color(0xFFD6BF95)),
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                    ),
                                    SizedBox(height: 4,),
                                    Text("Target 3–6 months",
                                      style: theme.titleSmall?.copyWith(
                                        color: AppColors.lightgrey,),)
                                  ],
                                )


                              ],),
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
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              spacing: 10,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text("Your strengths",
                                  style: theme.titleLarge?.copyWith(
                                      color: AppColors.lightgreen,
                                      fontSize: 14),),
                                Text(
                                  "Consistent income and a healthy 24% savings rate help keep your finances balanced.",
                                  style: theme.titleLarge?.copyWith(
                                      color: AppColors.lightgrey,
                                      fontSize: 12),),
                                Divider(color: AppColors.containerBorderColor,
                                  thickness: 1,
                                  indent: 20,
                                  endIndent: 20,),
                                Text("Room to grow",
                                  style: theme.titleLarge?.copyWith(
                                      color: Color(0xFFD6BF95), fontSize: 13),),

                                Text(
                                  "Your emergency fund is below the 3-month goal.",
                                  style: theme.titleLarge?.copyWith(
                                      color: AppColors.lightgrey,
                                      fontSize: 12),),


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
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              spacing: 10,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text("Your next best step",
                                  style: theme.titleLarge?.copyWith(
                                      color: AppColors.white, fontSize: 16),),
                                Text("Build your safety net",
                                  style: theme.titleLarge?.copyWith(
                                      color: AppColors.lightgrey,
                                      fontSize: 13),),
                                Text(
                                  "Set aside EGP 2,000 each month to grow your emergency fund toward 3 months of essential expenses.",
                                  style: theme.titleMedium?.copyWith(
                                      color: AppColors.lightgrey,
                                      fontSize: 12),),

                                Text("Build your safety net...",
                                  style: theme.titleLarge?.copyWith(
                                      color: AppColors.white, fontSize: 11),),


                              ],
                            ),
                          ),

                        )


                      ],)


                  ],
                ),
              ),
            ),
          )


          ),


        ],)
    );
  }
}