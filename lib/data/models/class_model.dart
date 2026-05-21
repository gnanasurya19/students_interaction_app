class ClassModel {
  final String id;
  final String subjectName;
  final String time;
  final String date;
  final String teacherName;
  final String teacherImage;
  final int colorHex;
  final bool isHomeworkCompleted;

  ClassModel({
    required this.id,
    required this.subjectName,
    required this.time,
    required this.date,
    required this.teacherName,
    required this.teacherImage,
    required this.colorHex,
    required this.isHomeworkCompleted,
  });
}
