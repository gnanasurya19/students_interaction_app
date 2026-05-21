import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Repositories
import 'package:students_interaction_app/domain/repositories/classroom_repository.dart';
import 'package:students_interaction_app/data/repositories/mock_classroom_repository.dart';
import 'package:students_interaction_app/domain/repositories/homework_repository.dart';
import 'package:students_interaction_app/data/repositories/mock_homework_repository.dart';
import 'package:students_interaction_app/domain/repositories/schedule_repository.dart';
import 'package:students_interaction_app/data/repositories/mock_schedule_repository.dart';
import 'package:students_interaction_app/domain/repositories/notification_repository.dart';
import 'package:students_interaction_app/data/repositories/mock_notification_repository.dart';
import 'package:students_interaction_app/domain/repositories/chat_repository.dart';
import 'package:students_interaction_app/data/repositories/mock_chat_repository.dart';

// ViewModels
import 'package:students_interaction_app/presentation/viewmodels/home_viewmodel.dart';
import 'package:students_interaction_app/presentation/viewmodels/schedule_viewmodel.dart';
import 'package:students_interaction_app/presentation/viewmodels/library_viewmodel.dart';
import 'package:students_interaction_app/presentation/viewmodels/homework_detail_viewmodel.dart';
import 'package:students_interaction_app/presentation/viewmodels/classroom_viewmodel.dart';
import 'package:students_interaction_app/presentation/viewmodels/notification_viewmodel.dart';

// Core
import 'package:students_interaction_app/core/theme/app_style.dart';
import 'package:students_interaction_app/core/navigation/app_router.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  static AppStyle _style = AppStyle();
  static AppStyle get style => _style;

  @override
  Widget build(BuildContext context) {
    _style = AppStyle(screenSize: MediaQuery.sizeOf(context));
    return MultiProvider(
      providers: [
        // Injecting Repository Interfaces with Mock Implementations
        Provider<ClassroomRepository>(create: (_) => MockClassroomRepository()),
        Provider<HomeworkRepository>(create: (_) => MockHomeworkRepository()),
        Provider<ScheduleRepository>(create: (_) => MockScheduleRepository()),
        Provider<NotificationRepository>(create: (_) => MockNotificationRepository()),
        Provider<ChatRepository>(create: (_) => MockChatRepository()),

        // Injecting ViewModels
        ChangeNotifierProvider(
          create: (context) => HomeViewModel(
            classroomRepository: context.read<ClassroomRepository>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => ScheduleViewModel(
            scheduleRepository: context.read<ScheduleRepository>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => LibraryViewModel(
            classroomRepository: context.read<ClassroomRepository>(),
            homeworkRepository: context.read<HomeworkRepository>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => HomeworkDetailViewModel(
            homeworkRepository: context.read<HomeworkRepository>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => ClassroomViewModel(
            chatRepository: context.read<ChatRepository>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => NotificationViewModel(
            notificationRepository: context.read<NotificationRepository>(),
          ),
        ),
      ],
      child: MaterialApp.router(
        theme: ThemeData(
          pageTransitionsTheme: PageTransitionsTheme(
            builders: {
              TargetPlatform.android: FadePageTransition(),
              TargetPlatform.iOS: FadePageTransition(),
            },
          ),
        ),
        themeMode: ThemeMode.system,
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
