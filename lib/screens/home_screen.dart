import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_string.dart';
import 'package:flutter_application_1/models/task_model.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/screens/add_task_screen.dart';
import 'package:flutter_application_1/widgets/custom_add_task.dart';
import 'package:flutter_application_1/widgets/date_addtask.dart';
import 'package:flutter_application_1/widgets/date_container.dart';
import 'package:flutter_application_1/widgets/home_app_bar.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String>statusList=["All","Complete","Todo"];
  int selectedIndexStatus=0;
  List<TaskModel> tasks=[];
  @override
  Widget build(BuildContext context) {
    final user = Hive.box<userModel>(AppString.userBox).get(0);

    if(selectedIndexStatus==0)
    {
       tasks=Hive.box<TaskModel>(AppString.taskBox).values.toList();
    }
    else if(selectedIndexStatus==1)
    {
       
       tasks=Hive.box<TaskModel>(AppString.taskBox).values.toList().where((e)=>e.status=="Complete").toList();
    }
    else
    {
       tasks=Hive.box<TaskModel>(AppString.taskBox).values.toList().where((e)=>e.status=="Todo").toList();
    }
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: ListView(
            children: [
              HomeAppBar(user: user, ),
              SizedBox(height: 20,),
              DateAddtask(),
              
            ],
          ),
        ),
      ),
    );
  }
}
