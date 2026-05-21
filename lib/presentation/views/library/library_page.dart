import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:students_interaction_app/core/theme/style_helpers.dart';
import 'package:students_interaction_app/core/constants/common_lib.dart';
import 'package:students_interaction_app/presentation/views/home/home_page.dart';
import 'package:students_interaction_app/presentation/viewmodels/library_viewmodel.dart';
import 'package:students_interaction_app/presentation/widgets/drop_down_widget.dart';

class LibraryPage extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  const LibraryPage({super.key, required this.navigationShell});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  @override
  Widget build(BuildContext context) {
    final libraryViewModel = context.watch<LibraryViewModel>();

    return Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: style.insets.lg),
                child: Row(
                  children: List.generate(libraryViewModel.tabs.length, (index) {
                    final ele = libraryViewModel.tabs[index];
                    final isSelected = widget.navigationShell.currentIndex == index;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          libraryViewModel.changeTab(index);
                          widget.navigationShell.goBranch(index);
                        },
                        child: Text(
                          ele,
                          textAlign: TextAlign.center,
                          style: style.text.boldLarge.copyWith(
                              color: isSelected
                                  ? AppColors.black
                                  : AppColors.borderGrey),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              )
                  .animate()
                  .slideX(begin: 0.5, duration: 300.ms)
                  .fadeIn(duration: 300.ms),
              Expanded(child: widget.navigationShell),
              Gap(90 * style.scale),
            ],
          ),
        ));
  }
}

class SubjectWidget extends StatelessWidget {
  const SubjectWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final libraryViewModel = context.watch<LibraryViewModel>();

    return SingleChildScrollView(
      child: Column(
        children: [
          const SearchField()
              .animate(delay: 250.ms)
              .fadeIn(duration: 300.ms)
              .moveY(begin: 40, duration: 300.ms),
          Padding(
            padding: EdgeInsets.symmetric(
                vertical: style.insets.sm, horizontal: style.insets.xl),
            child: Row(
              children: [
                Text('Subject: ',
                    style: style.text.semiBold
                        .copyWith(color: AppColors.textBlueGrey)),
                const DropDownWidget(),
                Gap(style.insets.lg),
                Text('Sort by: ',
                    style: style.text.semiBold
                        .copyWith(color: AppColors.textBlueGrey)),
                const DropDownWidget(),
              ],
            ),
          )
              .animate(delay: 500.ms)
              .moveY(begin: 20, duration: 300.ms)
              .scaleXY(begin: 1.05, duration: 300.ms)
              .fadeIn(duration: 300.ms),
          if (libraryViewModel.isLoading)
            const Center(child: CircularProgressIndicator())
          else
            ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final classItem = libraryViewModel.classes[index];
                  return ClassCard(
                    type: 'lib',
                    bgColor: Color(classItem.colorHex),
                    title: classItem.subjectName,
                    time: 'Today, ${classItem.time}',
                    profileUrl: classItem.teacherImage,
                    profileName: classItem.teacherName,
                    isHomeWorkCompleted: classItem.isHomeworkCompleted,
                  )
                      .animate(delay: 750.ms + (index * 100).ms)
                      .fadeIn(duration: 300.ms)
                      .moveY(begin: 40, duration: 300.ms)
                      .scaleXY(begin: 1.05, duration: 300.ms);
                },
                itemCount: libraryViewModel.classes.length),
        ],
      ),
    );
  }
}

class HomeWorkWidget extends StatelessWidget {
  const HomeWorkWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final libraryViewModel = context.watch<LibraryViewModel>();

    return SingleChildScrollView(
      child: Column(
        children: [
          const SearchField()
              .animate()
              .fadeIn(duration: 300.ms)
              .moveY(begin: 40, duration: 300.ms),
          Padding(
            padding: EdgeInsets.symmetric(
                vertical: style.insets.sm, horizontal: style.insets.xl),
            child: Row(
              children: [
                Text('Subject: ',
                    style: style.text.semiBold
                        .copyWith(color: AppColors.textBlueGrey)),
                const DropDownWidget(),
                Gap(style.insets.lg),
                Text('Sort by: ',
                    style: style.text.semiBold
                        .copyWith(color: AppColors.textBlueGrey)),
                const DropDownWidget(),
              ],
            ),
          )
              .animate(delay: 300.ms)
              .moveY(begin: 40, duration: 300.ms)
              .scaleXY(begin: 1.05, duration: 300.ms)
              .fadeIn(duration: 300.ms),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: style.insets.xl),
            child: Row(
              children: [
                Text(
                  'Thursday',
                  style: style.text.boldLarge,
                ),
                Gap(style.insets.sm),
                Text('${libraryViewModel.homeworks.length} tasks',
                    style: style.text.regularSmall
                        .copyWith(color: AppColors.textBlueGrey)),
                const Spacer(),
                Icon(Icons.calendar_month_outlined, size: style.icon.sm)
              ],
            ),
          )
              .animate(delay: 400.ms)
              .fadeIn(duration: 300.ms)
              .moveY(begin: 40, duration: 300.ms),
          Gap(style.insets.sm),
          if (libraryViewModel.isLoading)
            const Center(child: CircularProgressIndicator())
          else
            ListView.builder(
              shrinkWrap: true,
              itemCount: libraryViewModel.homeworks.length,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final hw = libraryViewModel.homeworks[index];
                return HomeWorkCard(
                  ontap: () => context.pushNamed('homework-detail'),
                  bgColor: Color(hw.colorHex),
                  icon: IconData(hw.iconCode, fontFamily: 'MaterialIcons'),
                  title: hw.title,
                  discription: hw.duration,
                  isDone: hw.isDone,
                )
                    .animate(delay: 600.ms + (index * 100).ms)
                    .fadeIn(duration: 300.ms)
                    .moveY(begin: 30, duration: 300.ms)
                    .scaleXY(begin: 1.05, duration: 300.ms);
              },
            ),
        ],
      ),
    );
  }
}

class HomeWorkCard extends StatelessWidget {
  final Color bgColor;
  final String discription;
  final String title;
  final IconData icon;
  final bool? isDone;
  final Function() ontap;
  const HomeWorkCard({
    super.key,
    required this.discription,
    required this.title,
    required this.icon,
    this.isDone,
    required this.bgColor,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(style.insets.sm),
      child: Material(
        clipBehavior: Clip.hardEdge,
        color: bgColor,
        borderRadius: BorderRadius.circular(style.radius.md),
        child: InkWell(
          onTap: ontap,
          child: Padding(
            padding: EdgeInsets.all(style.insets.xl),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(style.radius.md)),
                  padding: EdgeInsets.all(style.insets.md),
                  child: Icon(icon, size: style.icon.xs),
                ),
                Gap(style.insets.sm),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: style.text.semiBold
                            .copyWith(color: AppColors.black)),
                    Text(discription,
                        style: style.text.regularSmall
                            .copyWith(color: AppColors.textBlueGrey)),
                  ],
                ),
                const Spacer(),
                if (isDone != null)
                  Container(
                    padding: EdgeInsets.all(style.insets.rg),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(style.radius.md),
                    ),
                    child: Text(isDone! ? 'Done' : 'To Do',
                        style: style.text.regularSmall
                            .copyWith(color: AppColors.black)),
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LibraryWidget extends StatelessWidget {
  const LibraryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
