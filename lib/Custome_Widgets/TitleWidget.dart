import 'package:flutter/material.dart';

import '../core/Theme/AppColors/AppColors.dart';

class TitleWidget extends StatelessWidget {
  final int flex;

  final String title1;

  final String title2;

  const TitleWidget({
    super.key,
    required this.flex,
    required this.title1,
    this.title2 = "",
  });

  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Center(
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: [AppColors.lightblue, Colors.transparent],
                ),
              ),
            ),
          ),

          Expanded(
            flex: flex,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5,
                  children: [
                    Text(
                      title1,
                      style: theme.titleSmall?.copyWith(
                        color: AppColors.lightgrey,
                        fontFamily: "Poppins",
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.start,
                    ),

                    title2 == ""
                        ? SizedBox()
                        : Text(
                            title2,
                            style: theme.titleSmall?.copyWith(
                              color: AppColors.lightgrey,
                              fontFamily: "Poppins",
                              fontSize: 12,
                            ),
                            textAlign: TextAlign.start,
                          ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  end: Alignment.centerRight,
                  begin: Alignment.centerLeft,
                  colors: [AppColors.lightblue, Colors.transparent],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
