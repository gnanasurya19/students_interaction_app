import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:students_interaction_app/core/theme/style_helpers.dart';
import 'package:students_interaction_app/core/constants/common_lib.dart';
import 'package:students_interaction_app/data/models/notification_model.dart';
import 'package:students_interaction_app/presentation/viewmodels/notification_viewmodel.dart';
import 'package:students_interaction_app/presentation/widgets/back_button_widget.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<NotificationViewModel>();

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
                    'Notification',
                    style: style.text.boldXXLarge.copyWith(
                      color: AppColors.black,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      viewModel.markAllAsRead();
                    },
                    icon: const Icon(Icons.clear_all),
                  )
                ],
              ),
            ).animate().slideX(begin: 0.5).fadeIn(),
            Expanded(
              child: viewModel.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: viewModel.notifications.length,
                      itemBuilder: (context, index) {
                        final notif = viewModel.notifications[index];
                        return GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              barrierColor: Colors.black.withValues(alpha: 0.5),
                              context: context,
                              builder: (context) => NotificationModalWidget(
                                notification: notif,
                              ),
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.all(style.insets.sm),
                            padding: EdgeInsets.all(style.insets.xl),
                            decoration: BoxDecoration(
                                color: Color(notif.colorHex),
                                borderRadius: BorderRadius.circular(
                                    style.radius.md)),
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(style.insets.md),
                                  decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(
                                          style.radius.md)),
                                  child: Icon(
                                    IconData(notif.iconCode,
                                        fontFamily: 'MaterialIcons'),
                                    size: style.icon.xs,
                                  ),
                                ),
                                Gap(style.insets.sm),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(notif.title,
                                        style: style.text.semiBold.copyWith(
                                            color: AppColors.black)),
                                    Text(notif.description,
                                        style: style.text.regularSmall.copyWith(
                                            color: AppColors.textBlueGrey)),
                                  ],
                                )
                              ],
                            ),
                          ),
                        )
                            .animate(delay: (200 + index * 100).ms)
                            .fadeIn()
                            .moveY(begin: 45)
                            .scaleXY(begin: 1.05);
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }
}

class NotificationModalWidget extends StatelessWidget {
  final NotificationModel notification;
  const NotificationModalWidget({
    super.key,
    required this.notification,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(style.radius.xl),
            topRight: Radius.circular(style.radius.xl)),
      ),
      padding: EdgeInsets.all(style.insets.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Assessment report',
                style: style.text.semiBold,
              ),
              IconButton.outlined(
                onPressed: () {
                  context.pop();
                },
                icon: const Icon(Icons.close),
              )
            ],
          ),
          Gap(style.insets.xl),
          Row(
            children: [
              Container(
                height: 120,
                width: 120,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.blueBg,
                ),
                child: Text(
                  notification.grade ?? 'A+',
                  style: TextStyle(
                      fontFamily: 'Roboto-Bold', fontSize: 45 * style.scale),
                ),
              ),
              Gap(style.insets.xl),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.subjectName ?? 'Subject',
                    style: style.text.boldXLarge,
                  ),
                  Text(
                    notification.time ?? 'Today',
                    style: style.text.regular
                        .copyWith(color: AppColors.textBlueGrey),
                  ),
                  Gap(style.insets.md),
                  Row(
                    children: [
                      Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(style.insets.rg)),
                        width: 35,
                        height: 35,
                        child: Image.asset(
                          notification.teacherImage ?? 'assets/images/profile_3.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                      Gap(style.insets.md),
                      Text(notification.teacherName ?? 'Teacher',
                          style: style.text.bold)
                    ],
                  )
                ],
              )
            ],
          ),
          Gap(style.insets.xl),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.black,
              foregroundColor: AppColors.white,
              minimumSize: const Size(double.infinity, 55),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(style.radius.xl)),
            ),
            onPressed: () {},
            child: Text(
              'Show details',
              style: style.text.boldMedium,
            ),
          ),
          Gap(style.insets.xl),
        ],
      ),
    );
  }
}
