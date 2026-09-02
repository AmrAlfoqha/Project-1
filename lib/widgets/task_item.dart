import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/task_model.dart';

class TaskItem extends StatelessWidget {
  const TaskItem({super.key, required this.task, this.onDismissed});
final TaskModel task;
 final void Function(DismissDirection)? onDismissed; 
  @override
  Widget build(BuildContext context) {
    return Dismissible(
     onDismissed:onDismissed ,

    key: UniqueKey(), 
    background: Container(
      height: 100,
      color: Colors.green,
      child: Row(children: [
        Icon(Icons.done,color: Colors.white,),
        SizedBox(width:2,),
        Text("Complete",style: TextStyle(color: Colors.white,fontSize: 15,fontWeight: FontWeight.bold),)
      ],),
    ),
    secondaryBackground:Container(
      height: 100,
      color: const Color.fromARGB(255, 206, 23, 23),
      child: Row(children: [
        Icon(Icons.delete,color: Colors.white,),
        SizedBox(width:3,),
        Text("Delete",style: TextStyle(color: Colors.white,fontSize: 15,fontWeight: FontWeight.bold),)
      ],),
    ) 
    ,
    child: Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color:Color(task.color),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.taskTitle,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),),
                SizedBox(height: 10,),
                Row(children: [
                  Icon(Icons.alarm,color: Colors.white,),
                  SizedBox(width: 5,),
                  Text("${task.startTime}-${task.endTime}",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.white),maxLines: 1,overflow: TextOverflow.ellipsis,),
                
                ],),
                SizedBox(height: 10,),
                Text(task.descreption,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),maxLines: 1,overflow: TextOverflow.ellipsis,),
                
              ],
            ),
          )
          ,SizedBox(width: 20,),
          Container(height: 50,width: 1,color: const Color.fromARGB(255, 99, 86, 86),),
          RotatedBox(quarterTurns: 3,
          child:Text(task.status,style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),) ,),


        ],
      ),

    )
    
    
    );
  }
}