import 'package:students_interaction_app/data/models/homework_model.dart';
import 'package:students_interaction_app/data/models/lesson_video_model.dart';
import 'package:students_interaction_app/data/models/task_detail_model.dart';

abstract class HomeworkRepository {
  Future<List<HomeworkModel>> getHomeworkList();
  Future<List<LessonVideoModel>> getLessonVideos();
  Future<List<TaskDetailModel>> getTaskDetails();
}
