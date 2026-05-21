import 'package:gap/gap.dart';
import 'package:students_interaction_app/core/theme/style_helpers.dart';
import 'package:students_interaction_app/core/constants/common_lib.dart';
import 'package:students_interaction_app/presentation/widgets/back_button_widget.dart';

class TasksDetailPage extends StatefulWidget {
  const TasksDetailPage({super.key});

  @override
  State<TasksDetailPage> createState() => _TasksDetailPageState();
}

class _TasksDetailPageState extends State<TasksDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: style.insets.lg, vertical: style.insets.lg),
              child: Row(
                children: [
                  const BackButtonWidget(
                    color: AppColors.black,
                  ),
                  Gap(style.insets.md),
                  Text(
                    'Basic Mathematics',
                    style: style.text.boldMedium.copyWith(
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ).animate().slideX(begin: 0.5).fadeIn(),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: style.insets.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dec 30 10:00am',
                      style: style.text.regular
                          .copyWith(color: AppColors.textBlueGrey),
                    ).animate(delay: 200.ms).fadeIn(),
                    Gap(style.insets.xl),
                    Text(
                      'Introduction to math',
                      style: TextStyle(
                          fontFamily: 'Roboto-Bold', fontSize: 32 * style.scale),
                    )
                        .animate(delay: 250.ms)
                        .fadeIn()
                        .moveY(begin: 30)
                        .scaleXY(begin: 1.05),
                    Gap(style.insets.sm),
                    Text(
                      'A mathematical formula is a relationship or rule written with mathematical symbols. It usually connects two or more quantities with an equal sign.',
                      style: style.text.regularMedium
                          .copyWith(color: AppColors.textBlueGrey, height: 1.3),
                    )
                        .animate(delay: 350.ms)
                        .fadeIn()
                        .moveY(begin: 30)
                        .scaleXY(begin: 1.05),
                    Gap(style.insets.xl),
                    Row(
                      children: [
                        const StudentsImage(),
                        const Spacer(),
                        Container(
                          padding: EdgeInsets.all(style.insets.md),
                          decoration: BoxDecoration(
                              color: AppColors.greyBg,
                              borderRadius:
                                  BorderRadius.circular(style.radius.md)),
                          child: Text('+12 join', style: style.text.bold),
                        ),
                      ],
                    )
                        .animate(delay: 450.ms)
                        .fadeIn()
                        .moveY(begin: 30)
                        .scaleXY(begin: 1.05),
                    Gap(style.insets.xl),
                    Container(
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(style.radius.xl),
                      ),
                      child: Image.asset(
                        'assets/images/task_detail.png',
                        fit: BoxFit.cover,
                      ),
                    )
                        .animate(delay: 500.ms)
                        .fadeIn()
                        .scaleXY(begin: 1.05, duration: 400.ms),
                    Gap(style.insets.xl),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.black,
                        foregroundColor: AppColors.white,
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(style.radius.xl)),
                      ),
                      onPressed: () {
                        context.pushNamed('class-room');
                      },
                      label: Text(
                        'Join Class',
                        style: style.text.boldMedium,
                      ),
                    )
                        .animate(delay: 600.ms)
                        .fadeIn()
                        .moveY(begin: 30)
                        .scaleXY(begin: 1.05),
                    Gap(style.insets.xl),
                  ],
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}

class StudentsImage extends StatelessWidget {
  const StudentsImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        4,
        (index) => Align(
          widthFactor: 0.5,
          child: Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 2),
            ),
            child: CircleAvatar(
              backgroundImage:
                  AssetImage('assets/images/profile_${index + 1}.png'),
            ),
          ),
        ),
      ),
    );
  }
}
