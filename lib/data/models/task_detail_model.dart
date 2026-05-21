class TaskDetailModel {
  final String id;
  final String taskName;
  final int durationMinutes;
  final bool isUploaded;

  TaskDetailModel({
    required this.id,
    required this.taskName,
    required this.durationMinutes,
    required this.isUploaded,
  });
}
