import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:students_interaction_app/data/models/schedule_model.dart';
import 'package:students_interaction_app/domain/repositories/schedule_repository.dart';

class ScheduleViewModel extends ChangeNotifier {
  final ScheduleRepository _scheduleRepository;

  final List<String> weekDays = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
  List<ScheduleModel> _scheduledTasks = [];
  List<ScheduledTaskModel> _taskList = [];
  int _selectedDate = DateTime.now().day;
  int _firstDateOfTheWeek = 0;
  bool _isLoading = false;

  ScheduleViewModel({required ScheduleRepository scheduleRepository})
      : _scheduleRepository = scheduleRepository {
    _firstDateOfTheWeek = findFirstDateOfTheWeek().day;
    _selectedDate = DateTime.now().day;
    _initTaskList();
    loadSchedule();
  }

  List<ScheduleModel> get scheduledTasks => _scheduledTasks;
  List<ScheduledTaskModel> get taskList => _taskList;
  int get selectedDate => _selectedDate;
  int get firstDateOfTheWeek => _firstDateOfTheWeek;
  bool get isLoading => _isLoading;

  void _initTaskList() {
    _taskList = [
      ScheduledTaskModel(time: '08:00am'),
      ScheduledTaskModel(time: '09:00am'),
      ScheduledTaskModel(time: '10:00am'),
      ScheduledTaskModel(time: '11:00am'),
      ScheduledTaskModel(time: '12:00pm'),
      ScheduledTaskModel(time: '01:00pm'),
      ScheduledTaskModel(time: '02:00pm'),
      ScheduledTaskModel(time: '03:00pm'),
      ScheduledTaskModel(time: '04:00pm'),
      ScheduledTaskModel(time: '05:00pm'),
    ];
  }

  DateTime findFirstDateOfTheWeek() {
    final now = DateTime.now();
    final firstDay = now.subtract(Duration(days: now.weekday % 7));
    return DateTime(firstDay.year, firstDay.month, firstDay.day);
  }

  Future<void> loadSchedule() async {
    _isLoading = true;
    notifyListeners();

    try {
      _scheduledTasks = await _scheduleRepository.getScheduledTasks();
      await mergeList();
    } catch (e) {
      debugPrint('Error loading schedule: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> mergeList() async {
    for (var element in _taskList) {
      final timeStr = element.time!;
      final time = DateFormat('hh:mma').parse(timeStr.toUpperCase());
      
      ScheduleModel? matchedTask;
      for (var ele in _scheduledTasks) {
        if (ele.startTime == null) continue;
        final startTime = DateFormat('hh:mma').parse(ele.startTime!.toUpperCase());
        final diff = startTime.difference(time);
        
        if (diff == Duration.zero || (diff.inMinutes < 60 && diff.inMinutes > 0)) {
          matchedTask = ele;
          break;
        }
      }
      element.scheduledtask = matchedTask;
    }
  }

  void selectDate(int date) {
    if (_selectedDate != date) {
      _selectedDate = date;
      notifyListeners();
    }
  }
}
