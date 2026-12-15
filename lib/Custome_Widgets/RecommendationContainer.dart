import 'package:flutter/material.dart';

import '../core/Theme/AppColors/AppColors.dart';

class RecommendationContainer extends StatelessWidget {
  final String bankName;

  final String Amount;

  final String Rate;

  final String Duration;

  final String image;

  final String installment;

  final String percentage;

  final String Cause;

  const RecommendationContainer({
    super.key,

    required this.bankName,
    required this.Amount,
    required this.Rate,
    required this.Duration,
    required this.image,
    required this.installment,
    required this.percentage,
    required this.Cause,
  });

  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xD9353A55), Color(0xF2151724)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.containerBorderColor, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: 10,
                  children: [
                    Container(
                      width: 64,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Image.asset(
                          image,
                          width: 46.08000183105469,
                          height: 18.470399856567383,
                        ),
                      ),
                    ),
                    Column(
                      spacing: 2,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          bankName,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: AppColors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const Text(
                          "Personal loan · fixed rate",
                          style: TextStyle(
                            color: AppColors.lightgrey,
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.containerBorderColor,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: Center(
                          child: Text(
                            "${percentage}% match",
                            style: theme.titleLarge?.copyWith(
                              color: Color(0xFFCBD1EF),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  spacing: 2,
                  children: [
                    Text(
                      "Amount · EGP",
                      style: theme.titleSmall?.copyWith(
                        color: AppColors.lightgrey,
                        fontSize: 10,
                      ),
                    ),
                    Text(
                      Amount,
                      style: theme.titleLarge?.copyWith(
                        color: AppColors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),

                Column(
                  spacing: 2,
                  children: [
                    Text(
                      "Rate p.a.",
                      style: theme.titleSmall?.copyWith(
                        color: AppColors.lightgrey,
                        fontSize: 10,
                      ),
                    ),
                    Text(
                      "${Rate}%",
                      style: theme.titleLarge?.copyWith(
                        color: AppColors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),

                Column(
                  spacing: 2,
                  children: [
                    Text(
                      "Duration",
                      style: theme.titleSmall?.copyWith(
                        color: AppColors.lightgrey,
                        fontSize: 10,
                      ),
                    ),
                    Text(
                      "${Duration} mo",
                      style: theme.titleLarge?.copyWith(
                        color: AppColors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),

                Column(
                  spacing: 2,
                  children: [
                    Text(
                      "Installment · EGP",
                      style: theme.titleSmall?.copyWith(
                        color: AppColors.lightgrey,
                        fontSize: 10,
                      ),
                    ),
                    Text(
                      installment,
                      style: theme.titleLarge?.copyWith(
                        color: AppColors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            Divider(
              color: AppColors.containerBorderColor,
              thickness: 1,
              indent: 20,
              endIndent: 20,
            ),
            Text(
              "✧  WHY THIS LOAN",
              style: theme.titleLarge?.copyWith(
                color: Color(0xFFCBD1EF),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              Cause,
              style: theme.titleSmall?.copyWith(
                color: AppColors.lightgrey,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
