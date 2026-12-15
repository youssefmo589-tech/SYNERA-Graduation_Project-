import 'package:flutter/cupertino.dart';

import '../core/Theme/AppColors/AppColors.dart';
import '../core/gen/assets.gen.dart';

class HeaderWidget extends StatelessWidget {
  final String image;

  const HeaderWidget({
    super.key,
    this.image = "assets/images/CIB official logo.png",
  });

  Widget build(BuildContext context) {
    return Row(
      children: [
        Assets.images.logoMark.image(
          width: 23.67053985595703,
          height: 26.644237518310547,
        ),
        SizedBox(width: 6),
        Assets.images.wordmarkYNERA.image(
          width: 111.83999633789062,
          height: 16.31999969482422,
        ),
        Spacer(),
        Container(
          decoration: BoxDecoration(
            color: AppColors.ContainerBankColor,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Image.asset(image, width: 38, height: 15.231667518615723),
          ),
        ),

        SizedBox(width: 30),

        GestureDetector(
          onTap: () {},
          child: Assets.icons.notificationicon.svg(),
        ),
      ],
    );
  }
}
