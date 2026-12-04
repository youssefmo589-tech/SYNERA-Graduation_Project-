import 'package:flutter/material.dart';
import 'package:synera_graduation_project/Features/LayoutView/presentation/healthScreen/HealthScreen.dart';
import 'package:synera_graduation_project/Features/LayoutView/presentation/homeScreen/HomeScreen.dart';
import 'package:synera_graduation_project/Features/LayoutView/presentation/insightsScreen/InsightsScreen.dart';

import '../../../../core/Theme/AppColors/AppColors.dart';
import '../../../../core/gen/assets.gen.dart';
import '../analysisScreen/AnalysisScreen.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int _selectedIndex = 0;

  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    List<Widget> pages = [
      HomeScreen(),
      AnalysisScreen(),
      Healthscreen(),
      InsightsScreen(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: AppColors.black,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.white,
        selectedLabelStyle: theme.titleLarge?.copyWith(
          color: AppColors.white,
          fontSize: 10,
        ),
        unselectedItemColor: AppColors.lightgrey,
        unselectedLabelStyle: theme.titleMedium?.copyWith(
          color: AppColors.lightgrey,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
        items: [
          BottomNavigationBarItem(
            icon: Assets.icons.home.svg(
              colorFilter: ColorFilter.mode(
                AppColors.lightgrey,
                BlendMode.srcIn,
              ),
              width: 24,
              height: 24,
            ),
            activeIcon: Assets.icons.home.svg(
              colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Assets.icons.statistics.svg(
              colorFilter: ColorFilter.mode(
                AppColors.lightgrey,
                BlendMode.srcIn,
              ),
              width: 24,
              height: 24,
            ),
            activeIcon: Assets.icons.statistics.svg(
              colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
            label: "Analysis",
          ),

          BottomNavigationBarItem(
            icon: Assets.icons.favorite.svg(
              colorFilter: ColorFilter.mode(
                AppColors.lightgrey,
                BlendMode.srcIn,
              ),
              width: 24,
              height: 24,
            ),
            activeIcon: Assets.icons.favorite.svg(
              colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
            label: "Health",
          ),

          BottomNavigationBarItem(
            icon: Assets.icons.stars.svg(
              colorFilter: ColorFilter.mode(
                AppColors.lightgrey,
                BlendMode.srcIn,
              ),
              width: 24,
              height: 24,
            ),
            activeIcon: Assets.icons.stars.svg(
              colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
            label: "Insights",
          ),
        ],
      ),
    );
  }
}
