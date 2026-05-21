import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:students_interaction_app/core/constants/app_colors.dart';

class TabsPage extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const TabsPage({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
          bottomSheetTheme:
              const BottomSheetThemeData(backgroundColor: Colors.transparent)),
      child: Scaffold(
        body: navigationShell,
        bottomSheet: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 250,
              height: 70,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      color: AppColors.black.withValues(alpha: 0.3),
                      offset: const Offset(0, 0),
                      blurRadius: 20),
                ],
                borderRadius: BorderRadius.circular(50),
                color: AppColors.white,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: List.generate(
                  pageList.length,
                  (index) {
                    return Expanded(
                      child: IconButton(
                        style: IconButton.styleFrom(
                          backgroundColor: navigationShell.currentIndex == index
                              ? AppColors.black
                              : null,
                        ),
                        onPressed: () {
                          navigationShell.goBranch(index);
                        },
                        icon: Icon(pageList[index].icon),
                        color: navigationShell.currentIndex == index
                            ? AppColors.white
                            : AppColors.black,
                      ),
                    );
                  },
                ),
              ),
            ).animate().moveY(begin: 100, end: 0, delay: 1.seconds),
          ],
        ),
      ),
    );
  }

  static List<TabItemModel> pageList = [
    TabItemModel(page: 'home', icon: Icons.home),
    TabItemModel(page: 'schedule', icon: Icons.calendar_month_rounded),
    TabItemModel(page: 'tasks', icon: Icons.list_alt)
  ];
}

class TabItemModel {
  final String page;
  final IconData icon;

  TabItemModel({required this.page, required this.icon});
}
