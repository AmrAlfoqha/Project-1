import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_string.dart';
import 'package:flutter_application_1/models/task_model.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/widgets/date_addtask.dart';
import 'package:flutter_application_1/widgets/date_container.dart';
import 'package:flutter_application_1/widgets/home_app_bar.dart';
import 'package:flutter_application_1/widgets/task_item.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> statusList = ["All", "Complete", "Todo"];

  int selectedIndexStatus = 0;

  final Box<TaskModel> myBox =
      Hive.box<TaskModel>(AppString.taskBox);

  @override
  Widget build(BuildContext context) {
    final user =
        Hive.box<userModel>(AppString.userBox).get(0);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: ListView(
            children: [
              HomeAppBar(
                user: user,
              ),

              const SizedBox(height: 20),

              DateAddtask(),

              const SizedBox(height: 20),

              Row(
                children: List.generate(
                  statusList.length,
                  (index) => Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5.0,
                      ),
                      child: DateContainer(
                        statusText: statusList[index],
                        isActive:
                            index == selectedIndexStatus,
                        onTap: () {
                          setState(() {
                            selectedIndexStatus = index;
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              ValueListenableBuilder<Box<TaskModel>>(
                valueListenable: myBox.listenable(),
                builder: (context, box, child) {
                  List<TaskModel> tasks;

                  // All
                  if (selectedIndexStatus == 0) {
                    tasks = box.values.toList();
                  }

                  // Complete
                  else if (selectedIndexStatus == 1) {
                    tasks = box.values
                        .where(
                          (task) =>
                              task.status == "Complete",
                        )
                        .toList();
                  }

                  // Todo
                  else {
                    tasks = box.values
                        .where(
                          (task) =>
                              task.status != "Complete",
                        )
                        .toList();
                  }

                  if (tasks.isEmpty) {
                    return Lottie.asset(
                      "assets/images/empty box3.json",
                    );
                  }

                  return ListView.separated(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),
                    itemCount: tasks.length,

                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),

                    itemBuilder: (context, index) {
                      return TaskItem(
                        task: tasks[index],
                        onDismissed: (direction) {
                          if (direction ==
                              DismissDirection.startToEnd) {
                            updateTask(tasks[index]);
                          } else if (direction ==
                              DismissDirection.endToStart) {
                            deleteTask(tasks[index]);
                          }
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void updateTask(TaskModel task) {
    final boxIndex =
        myBox.values.toList().indexOf(task);

    if (boxIndex != -1) {
      task.status = "Complete";

      myBox.putAt(boxIndex, task);
    }
  }

  void deleteTask(TaskModel task) {
    final boxIndex =
        myBox.values.toList().indexOf(task);

    if (boxIndex != -1) {
      myBox.deleteAt(boxIndex);
    }
  }
}