import 'package:students_interaction_app/data/models/class_model.dart';

abstract class ClassroomRepository {
  Future<List<ClassModel>> getClasses();
  Future<ClassModel?> getNextClass();
}
