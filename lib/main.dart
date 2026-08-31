import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_string.dart';
import 'package:flutter_application_1/models/task_model.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/taskati.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(userModelAdapter());
  await Hive.openBox<userModel>(AppString.userBox);
  
  Hive.registerAdapter(TaskModelAdapter());
  await Hive.openBox<TaskModel>(AppString.taskBox);

  runApp(Taskati());
}