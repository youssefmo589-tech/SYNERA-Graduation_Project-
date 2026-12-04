import 'package:flutter/material.dart';

import '../core/Theme/AppColors/AppColors.dart';

class ISIContainerWidget extends StatelessWidget {
  final String title1;

  final String title2;

  final String title3;

  const ISIContainerWidget({
    super.key,
    required this.title1,
    required this.title2,
    required this.title3,
  });

  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xD9353A55), Color(0xF2151724)],
        ),
        border: Border.all(color: AppColors.containerBorderColor, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Text(
              title1,
              style: theme.titleSmall?.copyWith(
                color: AppColors.lightgrey,
                fontSize: 10,
              ),
            ),
            Text(
              title2,
              style: theme.titleLarge?.copyWith(
                color: AppColors.white,
                fontSize: 20,
              ),
            ),
            Text(
              title3,
              style: theme.titleSmall?.copyWith(
                color: AppColors.lightgrey,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
