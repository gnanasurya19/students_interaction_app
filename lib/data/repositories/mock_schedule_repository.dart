import 'package:students_interaction_app/data/models/schedule_model.dart';
import 'package:students_interaction_app/domain/repositories/schedule_repository.dart';

class MockScheduleRepository implements ScheduleRepository {
  final List<ScheduleModel> _tasks = [
    ScheduleModel(
      date: '04.12.2024',
      startTime: '08:00am',
      endTime: '08:45am',
      scheduledTaskName: 'Basic mathematics',
    ),
    ScheduleModel(
      date: '04.12.2024',
      startTime: '10:00am',
      endTime: '11:00am',
      scheduledTaskName: 'English Grammer',
    ),
    ScheduleModel(
      date: '08.12.2024',
      startTime: '12:15pm',
      endTime: '01:00pm',
      scheduledTaskName: 'Science',
    ),
    ScheduleModel(
      date: '08.12.2024',
      startTime: '02:00pm',
      endTime: '03:00pm',
      scheduledTaskName: 'World History',
    ),
  ];

  @override
  Future<List<ScheduleModel>> getScheduledTasks() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _tasks;
  }
}
