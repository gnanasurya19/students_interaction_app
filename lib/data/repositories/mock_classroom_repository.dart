import 'package:students_interaction_app/data/models/class_model.dart';
import 'package:students_interaction_app/domain/repositories/classroom_repository.dart';

class MockClassroomRepository implements ClassroomRepository {
  final List<ClassModel> _classes = [
    ClassModel(
      id: '1',
      subjectName: 'Basic Mathematics',
      time: '10:00am',
      date: '30-12-2024',
      teacherName: 'Kathryn Murphy',
      teacherImage: 'assets/images/profile_4.png',
      colorHex: 0xffdee2ff, // AppColors.blueBg
      isHomeworkCompleted: true,
    ),
    ClassModel(
      id: '2',
      subjectName: 'Basic Mathematics',
      time: '10:00am',
      date: '30-12-2024',
      teacherName: 'Kathryn Murphy',
      teacherImage: 'assets/images/profile_3.png',
      colorHex: 0xffebfffb, // AppColors.greenBg
      isHomeworkCompleted: false,
    ),
    ClassModel(
      id: '3',
      subjectName: 'English Grammar',
      time: '11:00am',
      date: '30-12-2024',
      teacherName: 'Robert Fox',
      teacherImage: 'assets/images/profile_1.png',
      colorHex: 0xfffef7e4, // AppColors.pinkBg
      isHomeworkCompleted: true,
    ),
    ClassModel(
      id: '4',
      subjectName: 'Physics',
      time: '12:00pm',
      date: '30-12-2024',
      teacherName: 'Esther Howard',
      teacherImage: 'assets/images/profile_2.png',
      colorHex: 0xfff7f7f7, // AppColors.greyBg
      isHomeworkCompleted: false,
    ),
  ];

  @override
  Future<List<ClassModel>> getClasses() async {
    await Future.delayed(const Duration(milliseconds: 100)); // Simulate network latency
    return _classes;
  }

  @override
  Future<ClassModel?> getNextClass() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return ClassModel(
      id: 'next_1',
      subjectName: 'Basic mathematics',
      time: 'Today, 08:15pm',
      date: 'Today',
      teacherName: 'Jane Cooper',
      teacherImage: 'assets/images/profile_4.png',
      colorHex: 0xffdee2ff, // AppColors.blueBg
      isHomeworkCompleted: true,
    );
  }
}
