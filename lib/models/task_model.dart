  import 'package:hive_flutter/hive_flutter.dart';

part 'task_model.g.dart';
@HiveType(typeId: 1)
class TaskModel {
  TaskModel({
    required this.taskTitle,
    required this.descreption,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.color,
  });
  @HiveField(0)
  String taskTitle;
  @HiveField(1)
  String descreption;
  @HiveField(2)
  String date;
  @HiveField(3)
  String startTime;
  @HiveField(4)
  String endTime;
  @HiveField(5)
  String status;
  @HiveField(6)
  int color;
}
