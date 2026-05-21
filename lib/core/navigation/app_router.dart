import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:students_interaction_app/presentation/views/classroom/classroom_page.dart';
import 'package:students_interaction_app/presentation/views/home/home_page.dart';
import 'package:students_interaction_app/presentation/views/homework_detail/homework_detail.dart';
import 'package:students_interaction_app/presentation/views/library/library_page.dart';
import 'package:students_interaction_app/presentation/views/notification/notification_page.dart';
import 'package:students_interaction_app/presentation/views/practice/practice_page.dart';
import 'package:students_interaction_app/presentation/views/schedule/schedule_page.dart';
import 'package:students_interaction_app/presentation/views/tabs/tabs_page.dart';
import 'package:students_interaction_app/presentation/views/tasks_detail/tasks_detail_page.dart';
import 'package:students_interaction_app/presentation/views/welcome/welcome_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _sectionNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/welcome',
  routes: [
    GoRoute(
      path: '/practice',
      builder: (context, state) => const PracticePage(),
    ),
    GoRoute(
      path: '/welcome',
      name: 'welcome',
      builder: (context, state) => const WelcomePage(),
    ),
    GoRoute(
      path: '/task-detail',
      name: 'task-detail',
      builder: (context, state) => const TasksDetailPage(),
    ),
    GoRoute(
      path: '/class-room',
      name: 'class-room',
      builder: (context, state) => const ClassroomPage(),
    ),
    GoRoute(
      path: '/homework-detail',
      name: 'homework-detail',
      builder: (context, state) => const HomeworkDetailPage(),
    ),
    GoRoute(
      path: '/notification',
      name: 'notification',
      builder: (context, state) => const NotificationPage(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return TabsPage(
          navigationShell: navigationShell,
        );
      },
      branches: [
        StatefulShellBranch(
          initialLocation: '/home',
          navigatorKey: _sectionNavigatorKey,
          routes: [
            GoRoute(
              path: '/home',
              name: 'home',
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          initialLocation: '/schedule',
          routes: [
            GoRoute(
              path: '/schedule',
              name: 'schedule',
              builder: (context, state) => const SchedulePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          initialLocation: '/subjects',
          routes: [
            StatefulShellRoute.indexedStack(
              builder: (context, state, navigationShell) => LibraryPage(
                navigationShell: navigationShell,
              ),
              branches: [
                StatefulShellBranch(
                  initialLocation: '/subjects',
                  routes: [
                    GoRoute(
                      path: '/subjects',
                      builder: (context, state) => const SubjectWidget(),
                    ),
                  ],
                ),
                StatefulShellBranch(
                  initialLocation: '/home-works',
                  routes: [
                    GoRoute(
                      path: '/home-works',
                      builder: (context, state) => const HomeWorkWidget(),
                    ),
                  ],
                ),
                StatefulShellBranch(
                  initialLocation: '/library',
                  routes: [
                    GoRoute(
                      path: '/library',
                      builder: (context, state) => const LibraryWidget(),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);

class FadePageTransition extends PageTransitionsBuilder {
  @override
  Widget buildTransitions<T>(
      PageRoute<T> route,
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child) {
    return FadeTransition(
      opacity: animation,
      child: child,
    );
  }
}
