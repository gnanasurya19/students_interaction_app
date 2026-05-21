import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:students_interaction_app/core/theme/style_helpers.dart';
import 'package:students_interaction_app/core/constants/common_lib.dart';
import 'package:students_interaction_app/presentation/viewmodels/homework_detail_viewmodel.dart';
import 'package:students_interaction_app/presentation/widgets/back_button_widget.dart';

class HomeworkDetailPage extends StatefulWidget {
  const HomeworkDetailPage({super.key});

  @override
  State<HomeworkDetailPage> createState() => _HomeworkDetailPageState();
}

class _HomeworkDetailPageState extends State<HomeworkDetailPage> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeworkDetailViewModel>();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(style.insets.lg),
              child: Row(
                children: [
                  const BackButtonWidget(
                    color: AppColors.black,
                  ),
                  const SizedBox(width: 10),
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
              child: viewModel.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: style.insets.lg),
                            child: Row(
                              children: [
                                Text('Lessons Tutorial', style: style.text.bold),
                                const Spacer(),
                                Text('See all', style: style.text.semiBold),
                              ],
                            ),
                          )
                              .animate(delay: 150.ms)
                              .fadeIn()
                              .moveY(begin: 35)
                              .scaleXY(begin: 1.05),
                          Gap(style.insets.md),
                          SizedBox(
                            height: 150,
                            child: PageView.builder(
                              itemCount: viewModel.lessonVideos.length,
                              itemBuilder: (context, index) {
                                final video = viewModel.lessonVideos[index];
                                return Container(
                                  margin: EdgeInsets.symmetric(horizontal: style.insets.sm),
                                  child: Stack(
                                    fit: StackFit.loose,
                                    children: [
                                      Container(
                                        clipBehavior: Clip.hardEdge,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: AppColors.black,
                                          borderRadius: BorderRadius.circular(style.radius.md),
                                        ),
                                        child: Image.asset(
                                          video.thumbnailPath,
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            margin: EdgeInsets.all(style.insets.sm),
                                            child: Icon(
                                              Icons.play_circle,
                                              color: AppColors.white,
                                              size: style.icon.md,
                                            ),
                                          ),
                                          Container(
                                            alignment: Alignment.bottomCenter,
                                            padding: EdgeInsets.symmetric(
                                                horizontal: style.insets.lg,
                                                vertical: style.insets.lg),
                                            child: Row(
                                              children: [
                                                Text(video.title,
                                                    style: style.text.regular.copyWith(
                                                        color: AppColors.white)),
                                                const Spacer(),
                                                Text(video.duration,
                                                    style: style.text.regular
                                                        .copyWith(color: AppColors.white))
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                              padEnds: false,
                              controller: PageController(viewportFraction: 0.7),
                            ),
                          )
                              .animate(delay: 300.ms)
                              .fadeIn()
                              .slideX(begin: 0.5, curve: Curves.easeOut),
                          Gap(style.insets.sm),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: style.insets.xl, vertical: style.insets.md),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Tasks', style: style.text.bold),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(text: 'Done ${viewModel.doneTasksCount}', style: style.text.regular),
                                      TextSpan(
                                          text: '/${viewModel.totalTasksCount}',
                                          style: style.text.regular
                                              .copyWith(color: AppColors.textBlueGrey)),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )
                              .animate(delay: 500.ms)
                              .fadeIn()
                              .moveY(begin: 40)
                              .scaleXY(begin: 1.05),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: viewModel.taskDetails.length,
                            itemBuilder: (context, index) {
                              final task = viewModel.taskDetails[index];
                              return Container(
                                padding: EdgeInsets.all(style.insets.xl),
                                margin: EdgeInsets.all(style.insets.xs),
                                decoration: BoxDecoration(
                                  color: AppColors.blueExtraLight,
                                  borderRadius: BorderRadius.circular(style.insets.lg),
                                ),
                                child: Row(
                                  children: [
                                    Text(task.taskName, style: style.text.bold),
                                    Gap(style.insets.xl),
                                    Icon(
                                      Icons.access_time_filled_sharp,
                                      size: style.icon.xs,
                                      color: AppColors.textBlueGrey,
                                    ),
                                    Gap(style.insets.sm),
                                    DurationWidget(duration: task.durationMinutes.toDouble()),
                                    const Spacer(),
                                    Text(
                                      task.isUploaded ? 'Uploaded' : 'To Upload',
                                      style: style.text.semiBold,
                                    ),
                                  ],
                                ),
                              )
                                  .animate(delay: (500 + index * 100).ms)
                                  .fadeIn()
                                  .moveY(begin: 40)
                                  .scaleXY(begin: 1.05);
                            },
                          )
                        ],
                      ),
                    ),
            )
          ],
        ),
      ),
      floatingActionButton: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            elevation: 10,
            minimumSize: const Size(60, 55),
            backgroundColor: AppColors.black,
            foregroundColor: AppColors.white,
            iconColor: AppColors.white,
            iconSize: style.icon.sm,
          ),
          onPressed: () {},
          icon: const Padding(
            padding: EdgeInsets.only(left: 8),
            child: Icon(Icons.chat),
          ),
          label: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Text(
              'Chat',
              style: style.text.semiBold,
            ),
          )),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class DurationWidget extends StatefulWidget {
  final double duration;
  const DurationWidget({
    super.key,
    required this.duration,
  });

  @override
  State<DurationWidget> createState() => _DurationWidgetState();
}

class _DurationWidgetState extends State<DurationWidget> {
  double displayDuration = 0;
  @override
  void initState() {
    super.initState();
    durationGenerator();
  }

  void durationGenerator() async {
    for (double i = 1; i <= widget.duration; i++) {
      if (!mounted) return;
      await Future.delayed(10.ms, () {
        if (!mounted) return;
        setState(() {
          displayDuration = i;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '${displayDuration.toInt()} min',
      style: style.text.regular.copyWith(color: AppColors.textBlueGrey),
    );
  }
}
