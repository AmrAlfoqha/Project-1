import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/custom_add_task.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key, this.titlecontroller});
final TextEditingController? titlecontroller;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Task"),
        centerTitle: true,
        iconTheme: IconThemeData(
          color: Color(0xff4E5AE8),
          
        ),
        titleTextStyle: TextStyle(
          color: Color(0xff4e5ae8),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical:20 ,horizontal:16 ),
        child: Form(child: Column(
          children: [
            Text("Title",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),)
            ,CustomAddTask(
              hintText:"Enter Title"
              ,readOnly: false
            ,controller:titlecontroller
             ,validator: (value){
              if(value==null || value.isEmpty)
              return"Title Reqquired";
             },), 
          ],
        )),
      ),
    );
  }
}

/*
git init
git add .
git commit -m "First commit - Flutter project"
git branch
git remote add origin https://github.com/randirany/tasky.git


 */