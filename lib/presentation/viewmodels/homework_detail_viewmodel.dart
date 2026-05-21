import 'package:flutter/material.dart';
import 'package:students_interaction_app/data/models/lesson_video_model.dart';
import 'package:students_interaction_app/data/models/task_detail_model.dart';
import 'package:students_interaction_app/domain/repositories/homework_repository.dart';

class HomeworkDetailViewModel extends ChangeNotifier {
  final HomeworkRepository _homeworkRepository;

  List<LessonVideoModel> _lessonVideos = [];
  List<TaskDetailModel> _taskDetails = [];
  bool _isLoading = false;

  HomeworkDetailViewModel({required HomeworkRepository homeworkRepository})
      : _homeworkRepository = homeworkRepository {
    loadHomeworkDetail();
  }

  List<LessonVideoModel> get lessonVideos => _lessonVideos;
  List<TaskDetailModel> get taskDetails => _taskDetails;
  bool get isLoading => _isLoading;

  int get doneTasksCount => _taskDetails.where((task) => task.isUploaded).length;
  int get totalTasksCount => _taskDetails.length;

  Future<void> loadHomeworkDetail() async {
    _isLoading = true;
    notifyListeners();

    try {
      final videosFuture = _homeworkRepository.getLessonVideos();
      final tasksFuture = _homeworkRepository.getTaskDetails();

      _lessonVideos = await videosFuture;
      _taskDetails = await tasksFuture;
    } catch (e) {
      debugPrint('Error loading homework details: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
