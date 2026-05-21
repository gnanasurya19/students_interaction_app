class NotificationModel {
  final String id;
  final String title;
  final String description;
  final int iconCode;
  final int colorHex;
  final String? grade;
  final String? teacherName;
  final String? teacherImage;
  final String? subjectName;
  final String? time;

  NotificationModel({
    required this.id,
    required this.title,
    required this.description,
    required this.iconCode,
    required this.colorHex,
    this.grade,
    this.teacherName,
    this.teacherImage,
    this.subjectName,
    this.time,
  });
}
