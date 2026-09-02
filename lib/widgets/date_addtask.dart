import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/add_task_screen.dart';

class DateAddtask extends StatelessWidget {
  final void Function()? onPressed;

  const DateAddtask({
    super.key,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Text(
            "October 30, 2023",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          Spacer(),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xff4E5AE8),
              foregroundColor: Colors.white,
              disabledBackgroundColor: const Color(0xff4E5AE8),
              disabledForegroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
            ),

            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddTaskScreen(),
                ),
              );
            },

            child: Row(
              children: [
                Icon(Icons.add),
                SizedBox(width: 10),
                Text("Add Task"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}