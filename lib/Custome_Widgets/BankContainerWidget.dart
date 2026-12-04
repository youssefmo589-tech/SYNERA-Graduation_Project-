import 'package:flutter/cupertino.dart';

import '../core/Theme/AppColors/AppColors.dart';

class BankContainerWidget extends StatelessWidget {
  final String image;

  const BankContainerWidget({super.key, required this.image});

  Widget build(BuildContext context) {
    return Container(
      width: 78,
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.ContainerBankColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(image),
      ),
    );
  }
}
