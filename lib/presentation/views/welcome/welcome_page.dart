import 'package:lottie/lottie.dart';
import 'package:students_interaction_app/core/theme/style_helpers.dart';
import 'package:students_interaction_app/core/constants/common_lib.dart';
import 'package:students_interaction_app/presentation/widgets/start_button.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  bool pageTransitoinCompleted = false;
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        pageTransitoinCompleted = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffbfbfc),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 6,
              child: Lottie.asset('assets/lottie/student.json', repeat: false),
            ),
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: style.insets.lg),
                    child: Text(
                      "The only study app you'll ever need",
                      textAlign: TextAlign.center,
                      style: style.text.boldsuperLarge.copyWith(height: 1.2),
                    )
                        .animate()
                        .scaleXY(
                            begin: 0.85,
                            end: 1,
                            delay: const Duration(milliseconds: 200),
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.fastOutSlowIn)
                        .moveY(begin: 35, end: 0)
                        .fade(
                          begin: 0,
                          end: 1,
                          delay: const Duration(milliseconds: 200),
                          duration: const Duration(milliseconds: 400),
                        ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: style.insets.xl, vertical: style.insets.lg),
                    child: Text(
                      'Upload class study materials, create electronic flashcards to study',
                      textAlign: TextAlign.center,
                      style: style.text.regularMedium
                          .copyWith(color: AppColors.textBlueGrey),
                    )
                        .animate()
                        .scaleXY(
                          begin: 0.85,
                          end: 1,
                          delay: const Duration(milliseconds: 400),
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.fastOutSlowIn,
                        )
                        .moveY(begin: 35, end: 0)
                        .fade(
                            begin: 0,
                            end: 1,
                            delay: const Duration(milliseconds: 400),
                            duration: const Duration(milliseconds: 400)),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(bottom: style.insets.xxl),
                      alignment: Alignment.bottomCenter,
                      child: LaunchButton(
                        name: "Let's start",
                        onPressed: () {
                          context.goNamed('home');
                        },
                      ).animate().scaleXY(
                          begin: 0,
                          end: 1,
                          duration: const Duration(milliseconds: 200),
                          delay: const Duration(milliseconds: 600)),
                    ),
                  )
                ],
              ),
            ),
          ],
        ).animate().moveY(
            begin: MediaQuery.sizeOf(context).height / 2,
            end: 0,
            duration: const Duration(milliseconds: 400)),
      ),
    );
  }
}
