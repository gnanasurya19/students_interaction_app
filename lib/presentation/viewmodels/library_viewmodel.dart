import 'package:flutter/material.dart';
import 'package:students_interaction_app/data/models/class_model.dart';
import 'package:students_interaction_app/data/models/homework_model.dart';
import 'package:students_interaction_app/domain/repositories/classroom_repository.dart';
import 'package:students_interaction_app/domain/repositories/homework_repository.dart';

class LibraryViewModel extends ChangeNotifier {
  final ClassroomRepository _classroomRepository;
  final HomeworkRepository _homeworkRepository;

  final List<String> tabs = ["Subjects", "HomeWorks", "Library"];
  String _selectedTab = "Subjects";
  int _selectedTabIndex = 0;

  List<ClassModel> _classes = [];
  List<HomeworkModel> _homeworks = [];
  bool _isLoading = false;

  LibraryViewModel({
    required ClassroomRepository classroomRepository,
    required HomeworkRepository homeworkRepository,
  })  : _classroomRepository = classroomRepository,
        _homeworkRepository = homeworkRepository {
    loadLibraryData();
  }

  String get selectedTab => _selectedTab;
  int get selectedTabIndex => _selectedTabIndex;
  List<ClassModel> get classes => _classes;
  List<HomeworkModel> get homeworks => _homeworks;
  bool get isLoading => _isLoading;

  void changeTab(int index) {
    if (index >= 0 && index < tabs.length) {
      _selectedTabIndex = index;
      _selectedTab = tabs[index];
      notifyListeners();
    }
  }

  Future<void> loadLibraryData() async {
    _isLoading = true;
    notifyListeners();

    try {
      final classesFuture = _classroomRepository.getClasses();
      final homeworksFuture = _homeworkRepository.getHomeworkList();

      _classes = await classesFuture;
      _homeworks = await homeworksFuture;
    } catch (e) {
      debugPrint('Error loading library data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
