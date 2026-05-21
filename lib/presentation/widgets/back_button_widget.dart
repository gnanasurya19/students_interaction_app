import 'package:flutter/material.dart';
import 'package:students_interaction_app/core/constants/app_colors.dart';
import 'package:students_interaction_app/core/theme/style_helpers.dart';

class BackButtonWidget extends StatelessWidget {
  final Color color;
  const BackButtonWidget({
    super.key,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
        style: IconButton.styleFrom(
            padding: EdgeInsets.all(style.insets.rg),
            shape: ContinuousRectangleBorder(
              side: BorderSide(
                  color:
                      color == AppColors.black ? AppColors.borderGrey : color),
              borderRadius: BorderRadius.circular(style.radius.lg),
            )),
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Icon(
          Icons.arrow_back_ios_rounded,
          size: style.icon.xs,
          color: color,
        ));
  }
}
