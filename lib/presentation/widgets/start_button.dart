import 'package:students_interaction_app/core/theme/style_helpers.dart';
import 'package:students_interaction_app/core/constants/common_lib.dart';

class LaunchButton extends StatefulWidget {
  final String name;
  final Function() onPressed;
  const LaunchButton({
    super.key,
    required this.name,
    required this.onPressed,
  });

  @override
  State<LaunchButton> createState() => _LaunchButtonState();
}

class _LaunchButtonState extends State<LaunchButton> {
  double scale = 1;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        setState(() {
          scale = 0.95;
        });
      },
      onTapCancel: () {
        setState(() {
          scale = 1;
        });
      },
      child: Transform.scale(
        scale: scale,
        child: ElevatedButton(
            onPressed: widget.onPressed,
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(style.insets.xl),
              foregroundColor: AppColors.white,
              backgroundColor: AppColors.black,
            ),
            child: Text(
              widget.name,
              style: style.text.semiBoldMedium,
            )),
      ),
    );
  }
}
