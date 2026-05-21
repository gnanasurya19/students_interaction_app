import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:students_interaction_app/core/theme/style_helpers.dart';
import 'package:students_interaction_app/core/constants/common_lib.dart';
import 'package:students_interaction_app/presentation/views/tasks_detail/tasks_detail_page.dart';
import 'package:students_interaction_app/presentation/viewmodels/classroom_viewmodel.dart';
import 'package:students_interaction_app/presentation/widgets/back_button_widget.dart';

class ClassroomPage extends StatefulWidget {
  const ClassroomPage({super.key});

  @override
  State<ClassroomPage> createState() => _ClassroomPageState();
}

class _ClassroomPageState extends State<ClassroomPage> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ClassroomViewModel>();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 6,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    clipBehavior: Clip.hardEdge,
                    margin: EdgeInsets.all(style.insets.sm),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(style.radius.xl),
                    ),
                    child: Image.asset(
                      'assets/images/english_class.png',
                      fit: BoxFit.cover,
                      color: AppColors.black.withValues(alpha: 0.2),
                      colorBlendMode: BlendMode.darken,
                    )
                        .animate()
                        .scaleXY(
                            begin: 1.1,
                            end: 1,
                            delay: const Duration(milliseconds: 200),
                            duration: const Duration(milliseconds: 400))
                        .fadeIn(duration: const Duration(milliseconds: 400)),
                  ),
                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(style.insets.lg),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const BackButtonWidget(color: Colors.white),
                            Gap(style.insets.lg),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('English grammar',
                                    style: style.text.boldLarge
                                        .copyWith(color: AppColors.white)),
                                Gap(style.insets.xs),
                                Text('00:20:40',
                                    style: style.text.bold
                                        .copyWith(color: AppColors.white)),
                              ],
                            )
                          ],
                        )
                            .animate(delay: 300.ms)
                            .fadeIn(duration: 300.ms)
                            .slideX(begin: 0.5, duration: 400.ms),
                      ),
                      Expanded(
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                margin: EdgeInsets.only(
                                    left: style.insets.lg,
                                    bottom: style.insets.lg),
                                height: 150,
                                width: 140,
                                clipBehavior: Clip.hardEdge,
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(style.radius.xl),
                                ),
                                child: Image.asset(
                                  'assets/images/profile_image.png',
                                  fit: BoxFit.cover,
                                ),
                              ).animate(delay: 400.ms).fadeIn(),
                              const Spacer(),
                              Container(
                                padding: EdgeInsets.all(style.insets.lg),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ClassRoomIconBtnWidget(
                                      icon: viewModel.isMicOn ? Icons.mic : Icons.mic_off,
                                      isActive: viewModel.isMicOn,
                                      onPressed: () => viewModel.toggleMic(),
                                    ),
                                    Gap(style.insets.xs),
                                    ClassRoomIconBtnWidget(
                                      icon: viewModel.isVideoOn
                                          ? Icons.videocam_rounded
                                          : Icons.videocam_off_rounded,
                                      isActive: viewModel.isVideoOn,
                                      onPressed: () => viewModel.toggleVideo(),
                                    ),
                                    Gap(style.insets.xs),
                                    ClassRoomIconBtnWidget(
                                      icon: viewModel.isHandRaised
                                          ? Icons.back_hand_rounded
                                          : Icons.back_hand_outlined,
                                      isActive: viewModel.isHandRaised,
                                      onPressed: () => viewModel.toggleHandRaised(),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ).animate().fadeIn(duration: 300.ms),
                ],
              ),
            ),
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.all(style.insets.lg),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            IconButton.outlined(
                                style: IconButton.styleFrom(
                                  foregroundColor: AppColors.black,
                                  iconSize: style.icon.sm,
                                  side: const BorderSide(
                                      color: AppColors.borderGrey),
                                  shape: ContinuousRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(style.radius.xl),
                                  ),
                                ),
                                onPressed: () {},
                                icon: const Icon(Icons.add)),
                            const StudentsImage(),
                          ],
                        )
                      ],
                    ),
                  ),
                  Expanded(
                      child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.greyBg,
                      borderRadius: BorderRadius.circular(style.radius.xl),
                    ),
                    margin: EdgeInsets.all(style.insets.sm),
                    padding: EdgeInsets.all(style.insets.xl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ListView.builder(
                            itemCount: viewModel.chatMessages.length,
                            itemBuilder: (context, index) {
                              final msg = viewModel.chatMessages[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(msg.senderName,
                                        style: style.text.bold
                                            .copyWith(color: AppColors.black)),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(msg.messageText,
                                            style: style.text.regularSmall.copyWith(
                                                color: AppColors.textBlueGrey)),
                                        Text(msg.timestamp,
                                            style: style.text.regularSmall.copyWith(
                                                color: AppColors.textBlueGrey)),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              style: IconButton.styleFrom(
                                backgroundColor: AppColors.white,
                                padding: EdgeInsets.all(style.insets.rg),
                                shape: ContinuousRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      style.radius.xl),
                                ),
                              ),
                              onPressed: () {},
                              icon: const Icon(Icons.attach_file_outlined),
                            ),
                            Gap(style.insets.sm),
                            Expanded(
                              child: TextField(
                                controller: _messageController,
                                onSubmitted: (text) {
                                  viewModel.sendChatMessage(text);
                                  _messageController.clear();
                                },
                                decoration: InputDecoration(
                                    isDense: true,
                                    contentPadding:
                                        EdgeInsets.all(style.insets.md),
                                    hintText: 'Text message...',
                                    filled: true,
                                    fillColor: AppColors.white,
                                    enabled: true,
                                    suffixIcon: IconButton(
                                      icon: const Icon(Icons.send),
                                      onPressed: () {
                                        viewModel.sendChatMessage(_messageController.text);
                                        _messageController.clear();
                                      },
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide.none,
                                        borderRadius: BorderRadius.circular(
                                            style.radius.xl)),
                                    focusedBorder: InputBorder.none),
                              ),
                            )
                          ],
                        )
                            .animate(delay: 500.ms)
                            .fadeIn(duration: 250.ms)
                            .moveY(begin: 25, duration: 250.ms),
                      ],
                    ),
                  )
                          .animate(delay: 400.ms)
                          .fadeIn(duration: 250.ms)
                          .moveY(begin: 40, duration: 250.ms)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ClassRoomIconBtnWidget extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onPressed;

  const ClassRoomIconBtnWidget({
    super.key,
    required this.icon,
    required this.isActive,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
        style: IconButton.styleFrom(
          backgroundColor: isActive 
              ? AppColors.white.withValues(alpha: 0.4) 
              : Colors.redAccent.withValues(alpha: 0.6),
          foregroundColor: AppColors.white,
          padding: EdgeInsets.all(style.insets.md),
          shape: ContinuousRectangleBorder(
            borderRadius: BorderRadius.circular(style.radius.xxl),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(
          icon,
          size: style.icon.sm,
        ));
  }
}
