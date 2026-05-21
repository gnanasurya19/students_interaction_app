class ScheduleModel {
  final String? date;
  final String? startTime;
  final String? endTime;
  final String? scheduledTaskName;

  ScheduleModel({
    this.date,
    this.startTime,
    this.endTime,
    this.scheduledTaskName,
  });
}

class ScheduledTaskModel {
  final String? time;
  ScheduleModel? scheduledtask;

  ScheduledTaskModel({
    this.time,
    this.scheduledtask,
  });
}
