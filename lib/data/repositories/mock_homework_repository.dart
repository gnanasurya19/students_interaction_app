import 'package:flutter/material.dart';
import 'package:students_interaction_app/data/models/homework_model.dart';
import 'package:students_interaction_app/data/models/lesson_video_model.dart';
import 'package:students_interaction_app/data/models/task_detail_model.dart';
import 'package:students_interaction_app/domain/repositories/homework_repository.dart';

class MockHomeworkRepository implements HomeworkRepository {
  final List<HomeworkModel> _homeworks = [
    HomeworkModel(
      id: 'hw_1',
      title: 'Basic Mathematics',
      duration: '45 min',
      isDone: true,
      iconCode: Icons.calculate.codePoint,
      colorHex: 0xffdee2ff,
    ),
    HomeworkModel(
      id: 'hw_2',
      title: 'English Grammar',
      duration: '40 min',
      isDone: false,
      iconCode: Icons.library_books_rounded.codePoint,
      colorHex: 0xffebfffb,
    ),
    HomeworkModel(
      id: 'hw_3',
      title: 'Science',
      duration: '30 min',
      isDone: true,
      iconCode: Icons.science.codePoint,
      colorHex: 0xfffef7e4,
    ),
    HomeworkModel(
      id: 'hw_4',
      title: 'World History',
      duration: '35 min',
      isDone: false,
      iconCode: Icons.change_circle_sharp.codePoint,
      colorHex: 0xfff7f7f7,
    ),
  ];

  @override
  Future<List<HomeworkModel>> getHomeworkList() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _homeworks;
  }

  @override
  Future<List<LessonVideoModel>> getLessonVideos() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return [
      LessonVideoModel(
        id: 'v_1',
        title: 'Intro',
        duration: '30 min',
        thumbnailPath: 'assets/images/homework_intro.png',
      ),
      LessonVideoModel(
        id: 'v_2',
        title: 'Equations',
        duration: '45 min',
        thumbnailPath: 'assets/images/homework_intro.png',
      ),
      LessonVideoModel(
        id: 'v_3',
        title: 'Trigonometry',
        duration: '50 min',
        thumbnailPath: 'assets/images/homework_intro.png',
      ),
    ];
  }

  @override
  Future<List<TaskDetailModel>> getTaskDetails() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return [
      TaskDetailModel(
        id: 't_1',
        taskName: 'Task 1',
        durationMinutes: 30,
        isUploaded: true,
      ),
      TaskDetailModel(
        id: 't_2',
        taskName: 'Task 2',
        durationMinutes: 20,
        isUploaded: true,
      ),
      TaskDetailModel(
        id: 't_3',
        taskName: 'Task 3',
        durationMinutes: 40,
        isUploaded: true,
      ),
    ];
  }
}
