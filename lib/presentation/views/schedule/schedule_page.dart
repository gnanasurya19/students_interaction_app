import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:students_interaction_app/core/theme/style_helpers.dart';
import 'package:students_interaction_app/core/constants/app_colors.dart';
import 'package:students_interaction_app/presentation/viewmodels/schedule_viewmodel.dart';
import 'package:students_interaction_app/presentation/widgets/dotted_line_painter.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  @override
  Widget build(BuildContext context) {
    final scheduleViewModel = context.watch<ScheduleViewModel>();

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
                  Text(
                    'Schedule',
                    style: TextStyle(
                        fontFamily: 'Roboto-Bold', fontSize: 30 * style.scale),
                  ),
                  const Spacer(),
                  IconButton(
                    style: IconButton.styleFrom(
                        padding: const EdgeInsets.all(10),
                        side: const BorderSide(
                          color: AppColors.borderGrey,
                        ),
                        shape: ContinuousRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(style.radius.xl))),
                    onPressed: () {},
                    icon: const Icon(Icons.search),
                  )
                ],
              ),
            )
                .animate()
                .moveX(
                    begin: MediaQuery.sizeOf(context).width / 3,
                    duration: 200.ms)
                .fadeIn(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.all(style.insets.sm),
                      padding:
                          EdgeInsets.symmetric(horizontal: style.insets.xl),
                      decoration: BoxDecoration(
                          color: AppColors.greyBg,
                          borderRadius: BorderRadius.circular(style.insets.xl)),
                      child: Column(
                        children: [
                          Gap(style.insets.xl),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "This week",
                                style: style.text.boldXLarge,
                              ),
                              Text(
                                'See all',
                                style: style.text.bold,
                              )
                            ],
                          ),
                          Gap(style.insets.sm),
                          Row(
                            children: List.generate(scheduleViewModel.weekDays.length, (index) {
                              return Expanded(
                                child: Text(
                                  scheduleViewModel.weekDays[index].toUpperCase(),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      color: AppColors.textBlueGrey),
                                ),
                              );
                            }),
                          ),
                          Gap(style.insets.sm),
                          Row(
                            children: List.generate(
                              7,
                              (index) {
                                final dayNum = index + scheduleViewModel.firstDateOfTheWeek;
                                final isSelected = scheduleViewModel.selectedDate == dayNum;
                                return Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      scheduleViewModel.selectDate(dayNum);
                                    },
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: Container(
                                        height: 35,
                                        width: 35,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              style.radius.md),
                                          color: isSelected ? AppColors.black : null,
                                        ),
                                        child: Text(
                                          dayNum.toString(),
                                          textAlign: TextAlign.center,
                                          style: style.text.semiBold.copyWith(
                                            color: isSelected ? AppColors.white : null,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          Gap(style.insets.lg),
                        ],
                      ),
                    )
                        .animate(delay: 200.ms)
                        .moveY(begin: 40)
                        .fadeIn()
                        .scaleXY(begin: 1.1, end: 1),
                    if (scheduleViewModel.isLoading)
                      const Padding(
                        padding: EdgeInsets.all(20.0),
                        child: CircularProgressIndicator(),
                      )
                    else
                      const SceduledTaskList(),
                    Gap(80 * style.scale),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class SceduledTaskList extends StatelessWidget {
  const SceduledTaskList({super.key});

  @override
  Widget build(BuildContext context) {
    final scheduleViewModel = context.watch<ScheduleViewModel>();
    final taskList = scheduleViewModel.taskList;

    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: style.insets.lg),
        itemCount: taskList.length,
        itemBuilder: (context, index) => SizedBox(
              height: 125 * style.scale,
              child: Row(
                children: [
                  Text(
                    taskList[index].time ?? '',
                    style: style.text.regular
                        .copyWith(color: AppColors.textBlueGrey),
                  ).animate(delay: 400.ms).fadeIn(),
                  Gap(style.insets.lg),
                  Expanded(
                    child: LayoutBuilder(builder: (context, constraints) {
                      return Stack(
                        alignment: Alignment.center,
                        fit: StackFit.expand,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: CustomPaint(
                              painter: DottedLinePainter(
                                  color: AppColors.borderGrey),
                            ),
                          ),
                          if (taskList[index].scheduledtask != null)
                            Positioned(
                              left: Random().nextDouble() *
                                  (constraints.maxWidth -
                                      (constraints.maxWidth * 0.78)),
                              width: constraints.maxWidth * 0.78,
                              child: GestureDetector(
                                onTap: () {
                                  context.pushNamed('task-detail');
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: style.insets.xl,
                                      vertical: style.insets.lg),
                                  decoration: BoxDecoration(
                                      color: AppColors.blueBg,
                                      borderRadius: BorderRadius.circular(
                                          style.radius.md)),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                          taskList[index]
                                                  .scheduledtask
                                                  ?.scheduledTaskName ??
                                              '',
                                          style: style.text.semiBold),
                                      Text(
                                        '${taskList[index].scheduledtask?.startTime ?? ''} - ${taskList[index].scheduledtask?.endTime ?? ''}',
                                        style: style.text.regularSmall
                                            .copyWith(
                                                color: AppColors
                                                    .textBlueGrey),
                                      ),
                                    ],
                                  ),
                                ),
                              ))
                          .animate(delay: (500 + 100 * index).ms)
                          .moveX(begin: 50, duration: 400.ms)
                          .fadeIn(duration: 400.ms)
                        ],
                      );
                    }),
                  )
                ],
              ),
            ));
  }
}
