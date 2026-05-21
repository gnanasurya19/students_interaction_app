import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:students_interaction_app/core/theme/style_helpers.dart';
import 'package:students_interaction_app/core/constants/common_lib.dart';
import 'package:students_interaction_app/presentation/viewmodels/home_viewmodel.dart';
import 'package:students_interaction_app/presentation/viewmodels/notification_viewmodel.dart';
import 'package:students_interaction_app/presentation/widgets/title_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final homeViewModel = context.watch<HomeViewModel>();
    final notificationViewModel = context.watch<NotificationViewModel>();
    final nextClass = homeViewModel.nextClass;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: ListView(
          children: [
            Gap(style.insets.lg),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: style.insets.lg),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    clipBehavior: Clip.hardEdge,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(10)),
                    width: 50 * style.scale,
                    height: 50 * style.scale,
                    child: Image.asset(
                      'assets/images/profile_4.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Gap(style.insets.lg),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hailee Steinfeld', style: style.text.boldMedium),
                      Gap(style.insets.xxs),
                      Text('Collage Student',
                          style: style.text.regular
                              .copyWith(color: AppColors.textBlueGrey)),
                    ],
                  ),
                  const Spacer(),
                  IconButton.outlined(
                    style: IconButton.styleFrom(
                      side: const BorderSide(color: AppColors.borderGrey),
                      shape: ContinuousRectangleBorder(
                          borderRadius: BorderRadius.circular(style.radius.xl)),
                      iconSize: style.icon.sm,
                    ),
                    onPressed: () {
                      context.pushNamed('notification');
                    },
                    icon: Badge(
                      isLabelVisible: notificationViewModel.unreadCount > 0,
                      label: Text(
                        '${notificationViewModel.unreadCount}',
                        style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                      alignment: const Alignment(0.60, -0.60),
                      backgroundColor: const Color(0xFF00FFCC),
                      child: const Icon(Icons.notifications_sharp),
                    ),
                  )
                ],
              ),
            )
                .animate(delay: 200.ms)
                .moveX(
                    begin: MediaQuery.sizeOf(context).width * 0.35,
                    end: 0,
                    duration: 250.ms)
                .fadeIn(),
            //Search
            Padding(
              padding: EdgeInsets.symmetric(vertical: style.insets.xl),
              child: const SearchField()
                  .animate(delay: 200.ms)
                  .moveY(begin: 40, end: 0, duration: 350.ms)
                  .fadeIn(),
            ),
            // Next class title
            const TitleWidget(name: 'Next class')
                .animate(delay: 400.ms)
                .moveY(begin: 30, end: 0, duration: 300.ms)
                .scaleX(begin: 1.1, end: 1)
                .fadeIn(),
            // colored container
            if (nextClass != null)
              ClassCard(
                bgColor: Color(nextClass.colorHex),
                type: 'home',
                isHomeWorkCompleted: nextClass.isHomeworkCompleted,
                title: nextClass.subjectName,
                time: nextClass.time,
                profileUrl: nextClass.teacherImage,
                profileName: nextClass.teacherName,
              )
                  .animate(delay: 500.ms)
                  .moveY(begin: 40, end: 0, duration: 200.ms)
                  .fadeIn()
            else if (homeViewModel.isLoading)
              const Center(child: CircularProgressIndicator())
            else
              Padding(
                padding: EdgeInsets.all(style.insets.lg),
                child: const Text('No classes scheduled'),
              ),
            const TitleWidget(name: 'Events')
                .animate(delay: 600.ms)
                .moveY(begin: 30, end: 0, duration: 200.ms)
                .scaleX(begin: 1.1, end: 1)
                .fadeIn(),
            ListView.builder(
              shrinkWrap: true,
              itemCount: 2,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.all(style.insets.sm),
                  decoration: BoxDecoration(
                      color: AppColors.blueBg,
                      borderRadius: BorderRadius.circular(style.radius.lg)),
                  child: Row(
                    children: [
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                          color: AppColors.borderGrey,
                          borderRadius: BorderRadius.circular(style.radius.lg),
                        ),
                      ),
                      Gap(style.insets.lg),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Comedy show', style: style.text.bold),
                          Gap(style.insets.md),
                          const Text('16 Dec, 06:30pm')
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        style: IconButton.styleFrom(
                            backgroundColor: AppColors.white,
                            iconSize: style.icon.xs,
                            shape: ContinuousRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(style.radius.xl))),
                        onPressed: () {
                          homeViewModel.toggleLike();
                        },
                        icon: Icon(
                          homeViewModel.isLiked ? Icons.favorite : Icons.favorite_border,
                          color: homeViewModel.isLiked ? Colors.red : AppColors.black,
                        ),
                      ),
                      Gap(style.insets.xl),
                    ],
                  ),
                )
                    .animate(delay: ((index * 100) + 600).ms)
                    .moveY(begin: 30, end: 0, duration: 200.ms)
                    .fadeIn();
              },
            ),
            Gap(90 * style.scale)
          ],
        ),
      ),
    );
  }
}

class ClassCard extends StatelessWidget {
  final String type;
  final Color bgColor;
  final String title;
  final String time;
  final String profileUrl;
  final String profileName;
  final bool isHomeWorkCompleted;
  const ClassCard({
    super.key,
    required this.type,
    required this.bgColor,
    required this.title,
    required this.time,
    required this.profileUrl,
    required this.profileName,
    required this.isHomeWorkCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: style.insets.sm, vertical: style.insets.md),
      padding: EdgeInsets.all(style.insets.md),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                decoration: BoxDecoration(
                    color: type == 'home'
                        ? AppColors.blueExtraLight
                        : AppColors.white,
                    borderRadius: BorderRadius.circular(style.radius.lg)),
                margin: EdgeInsets.only(
                    top: style.insets.md, left: style.insets.sm),
                padding: EdgeInsets.all(style.insets.md),
                child: const Icon(Icons.calculate),
              ),
              Container(
                padding: EdgeInsets.all(style.insets.sm),
                decoration: BoxDecoration(
                  color: type == 'home'
                      ? AppColors.blueExtraLight
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Text(
                      'Homework',
                      style: style.text.regularSmall,
                    ),
                    Gap(style.insets.xs),
                    if (isHomeWorkCompleted)
                      const Icon(
                        Icons.check_circle,
                        color: AppColors.black,
                      )
                    else
                      const Icon(
                        Icons.remove_circle,
                        color: AppColors.black,
                      )
                  ],
                ),
              ),
            ],
          ),
          Gap(style.insets.lg),
          Padding(
            padding: EdgeInsets.only(left: style.insets.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: style.text.semiBoldMedium,
                ),
                Gap(style.insets.xxs),
                Text(
                  time,
                  style: style.text.regular
                      .copyWith(color: AppColors.textBlueGrey),
                ),
                Gap(style.insets.lg),
                Row(
                  children: [
                    Container(
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(style.insets.rg)),
                      width: 35,
                      height: 35,
                      child: Image.asset(
                        profileUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Gap(style.insets.md),
                    Text(profileName, style: style.text.bold)
                  ],
                )
              ],
            ),
          ),
          Gap(style.insets.rg),
        ],
      ),
    );
  }
}

class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: style.insets.lg),
      child: TextField(
        decoration: InputDecoration(
          filled: true,
          isDense: true,
          contentPadding: EdgeInsets.all(style.insets.rg),
          fillColor: AppColors.greyLight,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          hintText: 'Search',
          hintStyle: style.text.regular.copyWith(color: AppColors.textBlueGrey),
          prefixIconConstraints: const BoxConstraints(minWidth: 0),
          prefixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Icon(
              Icons.search,
              size: style.icon.rg,
            ),
          ),
        ),
      ),
    );
  }
}
