import 'package:flutter/material.dart';
import 'package:students_interaction_app/core/theme/style_helpers.dart';

class TitleWidget extends StatelessWidget {
  final String name;
  const TitleWidget({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: style.insets.xl),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: style.text.boldXLarge,
          ),
          Text(
            'See all',
            style: style.text.bold,
          )
        ],
      ),
    );
  }
}
