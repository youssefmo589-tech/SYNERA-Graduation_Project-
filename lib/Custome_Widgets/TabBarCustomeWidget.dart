import 'package:flutter/material.dart';

import '../core/Theme/AppColors/AppColors.dart';

class TabBarCustomeWidgt extends StatelessWidget {
  final String title;

  final bool isselected;

  const TabBarCustomeWidgt({
    super.key,
    this.isselected = false,
    required this.title,
  });

  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Container(
      width: isselected ? 79 : 50,
      height: isselected ? 32 : 34,

      decoration: BoxDecoration(
        color: isselected ? Color(0xFFDDE2F4) : Colors.transparent,
        border: Border.all(
          color: isselected
              ? Colors.transparent
              : AppColors.containerBorderColor,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Text(
            title,
            style: isselected
                ? theme.titleLarge?.copyWith(
                    color: AppColors.black,
                    fontSize: 12,
                  )
                : theme.titleMedium?.copyWith(
                    color: Color(0xFFE7EAF5),
                    fontSize: 12,
                  ),
          ),
        ),
      ),
    );
  }
}
