import 'package:flutter/cupertino.dart';

import '../core/Theme/AppColors/AppColors.dart';

class AniContainer extends StatelessWidget {
  final List<double> values;

  final double barHeight;

  const AniContainer({
    super.key,
    required this.barHeight,
    required this.values,
  });

  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOut,
      width: 19,
      height: barHeight,
      decoration: BoxDecoration(
        color: const Color(0xFF747EAD),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
