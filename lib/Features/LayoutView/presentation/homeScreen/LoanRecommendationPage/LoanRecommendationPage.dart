import 'package:flutter/material.dart';
import 'package:synera_graduation_project/Custome_Widgets/HeaderWidget.dart';
import 'package:synera_graduation_project/Custome_Widgets/RecommendationContainer.dart';
import 'package:synera_graduation_project/Custome_Widgets/TabBarCustomeWidget.dart';

import '../../../../../core/Theme/AppColors/AppColors.dart';
import '../../../../../core/gen/assets.gen.dart';

class LoanRecommendationPage extends StatefulWidget {
  const LoanRecommendationPage({super.key});

  State<LoanRecommendationPage> createState() => _LoanRecommendationPageState();
}

class _LoanRecommendationPageState extends State<LoanRecommendationPage> {
  int _selectedindex = 0;

  List<String> banksName = ["All banks", "CIB", "NBE", "Misr", "Cairo"];

  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            right: 0,
            top: 0,
            child: Assets.images.lavenderAmbientLight.image(),
          ),
          Positioned(
            left: 0,
            bottom: 0,
            child: Assets.images.silverAmbientLight.image(),
          ),

          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      HeaderWidget(),
                      SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "‹  Back",
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: AppColors.lightgrey,
                                fontSize: 12,
                              ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Loan recommendations",
                        style: theme.titleLarge?.copyWith(
                          color: AppColors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4),

                      Text(
                        "Matched to your financial profile.",
                        style: theme.titleSmall?.copyWith(
                          color: AppColors.lightgrey,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                      SizedBox(height: 21),

                      DefaultTabController(
                        length: 5,

                        child: TabBar(
                          isScrollable: true,
                          tabAlignment: TabAlignment.start,
                          indicator: BoxDecoration(),
                          dividerHeight: 0,
                          labelPadding: EdgeInsets.symmetric(horizontal: 8),
                          onTap: (index) {
                            setState(() {
                              _selectedindex = index;
                            });
                          },

                          tabs: banksName
                              .map(
                                (item) => TabBarCustomeWidgt(
                                  title: item,
                                  isselected:
                                      banksName.indexOf(item) == _selectedindex
                                      ? true
                                      : false,
                                ),
                              )
                              .toList(),
                        ),
                      ),

                      SizedBox(height: 20),
                      Text(
                        "4 loans · ranked by fit",
                        style: theme.titleSmall?.copyWith(
                          color: AppColors.lightgrey,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 20),

                      Column(
                        spacing: 14,
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          RecommendationContainer(
                            bankName: "CIB",
                            Amount: "40,000",
                            Rate: "25.0",
                            Duration: "36",
                            image: Assets.images.cIBOfficialLogo.path,
                            installment: "1,590",
                            percentage: "94",
                            Cause:
                                "Your salary is already deposited with CIB and 6 regular deposits show stable income. The installment is 6.4% of your income.",
                          ),

                          RecommendationContainer(
                            bankName: "Banque Misr",
                            Amount: "40,000",
                            Rate: "23.0",
                            Duration: "36",
                            image: Assets.images.banqueMisrOfficialLogo.path,
                            installment: "1,584",
                            percentage: "89",
                            Cause:
                                "Lowest rate of the four banks at 23.0%. A 36-month term keeps the installment at 6.2% of your income.",
                          ),

                          RecommendationContainer(
                            bankName: "NBE",
                            Amount: "50,000",
                            Rate: "24.5",
                            Duration: "48",
                            image: Assets.images.surface1.path,
                            installment: "1,644",
                            percentage: "84",
                            Cause:
                                "The longer 48-month term gives the gentlest monthly payment (6.6% of income). Total interest is higher than on shorter terms.",
                          ),

                          RecommendationContainer(
                            bankName: "Banque du Caire",
                            Amount: "25,000",
                            Rate: "26.0",
                            Duration: "24",
                            image: Assets.images.banqueDuCaireOfficialLogo.path,
                            installment: "1,374",
                            percentage: "77",
                            Cause:
                                "Clears the debt fastest, in 24 months. Note: the 26.0% rate is the highest, and your emergency fund is under 3 months.",
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
