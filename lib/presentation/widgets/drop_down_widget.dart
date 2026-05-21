import 'package:students_interaction_app/core/theme/style_helpers.dart';
import 'package:students_interaction_app/core/constants/common_lib.dart';

class DropDownWidget extends StatefulWidget {
  const DropDownWidget({
    super.key,
  });

  @override
  State<DropDownWidget> createState() => _DropDownWidgetState();
}

class _DropDownWidgetState extends State<DropDownWidget> {
  final List<String> subjects = ['Maths', 'Science', 'English'];

  String selectedSubject = 'Maths';

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
        child: DropdownButton<String>(
      dropdownColor: AppColors.white,
      borderRadius: BorderRadius.circular(style.radius.sm),
      icon: const Icon(Icons.keyboard_arrow_down_rounded),
      value: selectedSubject,
      style: style.text.bold.copyWith(color: AppColors.black),
      items: subjects
          .map((ele) => DropdownMenuItem(
                value: ele,
                child: Text(
                  ele,
                ),
              ))
          .toList(),
      onChanged: (value) {
        setState(() {
          selectedSubject = value!;
        });
      },
    ));
  }
}
