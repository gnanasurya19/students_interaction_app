import 'package:flutter/material.dart';
import 'package:students_interaction_app/data/models/class_model.dart';
import 'package:students_interaction_app/domain/repositories/classroom_repository.dart';

class HomeViewModel extends ChangeNotifier {
  final ClassroomRepository _classroomRepository;

  ClassModel? _nextClass;
  bool _isLiked = false;
  bool _isLoading = false;

  HomeViewModel({required ClassroomRepository classroomRepository})
      : _classroomRepository = classroomRepository {
    loadHomeData();
  }

  ClassModel? get nextClass => _nextClass;
  bool get isLiked => _isLiked;
  bool get isLoading => _isLoading;

  Future<void> loadHomeData() async {
    _isLoading = true;
    notifyListeners();

    try {
      _nextClass = await _classroomRepository.getNextClass();
    } catch (e) {
      debugPrint('Error loading home data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleLike() {
    _isLiked = !_isLiked;
    notifyListeners();
  }
}
