import 'package:students_interaction_app/data/models/schedule_model.dart';

abstract class ScheduleRepository {
  Future<List<ScheduleModel>> getScheduledTasks();
}
