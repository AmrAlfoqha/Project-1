import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_string.dart';
import 'package:flutter_application_1/models/task_model.dart';
import 'package:flutter_application_1/widgets/custom_add_task.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:intl/intl.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({
    super.key,
    this.titlecontroller,
    this.descriptioncontroller,
    this.datecontroller,
    this.starttimecontroller,
    this.endtimecontroller,
  });

  final TextEditingController? titlecontroller;
  final TextEditingController? descriptioncontroller;
  final TextEditingController? datecontroller;
  final TextEditingController? starttimecontroller;
  final TextEditingController? endtimecontroller;

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  List<Color> colors = [
    Color(0xff4E5AE8),
    Color(0xffff8746),
    Color(0xffff4667),
  ];

  int activeSelectedColor = -1;

  final GlobalKey<FormState> fromKey = GlobalKey<FormState>();

  final TextEditingController dateController = TextEditingController();
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 245, 244, 244),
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
        padding: EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 16,
        ),
        child: Form(
          key: fromKey,
          child: Column(
            children: [
              Text(
                "Title",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              CustomAddTask(
                hintText: "Enter Title",
                readOnly: false,
                controller: widget.titlecontroller,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Title Reqquired";
                  } else {
                    return null;
                  }
                },
              ),

              SizedBox(height: 10),

              Text(
                "Description",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              CustomAddTask(
                hintText: "Enter Description",
                readOnly: false,
                controller: widget.descriptioncontroller,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Description Reqquired";
                  } else {
                    return null;
                  }
                },
                maxLine: 4,
              ),

              SizedBox(height: 10),

              Text(
                "Date",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              CustomAddTask(
                hintText: "2003-11-1",
                controller: dateController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Date Reqquired";
                  } else {
                    return null;
                  }
                },
                readOnly: true,
                suffixIcon: InkWell(
                  onTap: () {
                    showDatePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2028),
                      barrierDismissible: false,
                    ).then((value) {
                      if (value != null) {
                        dateController.text =
                            DateFormat.yMMMd().format(value);
                      }
                    });
                  },
                  child: Icon(Icons.date_range),
                ),
              ),

              SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "Start Time",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        CustomAddTask(
                          hintText: "09:08 PM",
                          readOnly: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Start Time Reqquired";
                            } else {
                              return null;
                            }
                          },
                          controller: startTimeController,
                          suffixIcon: InkWell(
                            onTap: () {
                              showTimePicker(
                                barrierDismissible: false,
                                context: context,
                                initialTime: TimeOfDay.now(),
                              ).then((value) {
                                startTimeController.text =
                                    value?.format(context) ?? "";
                              });
                            },
                            child: Icon(Icons.alarm),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "End Time",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        CustomAddTask(
                          hintText: "09:08 PM",
                          readOnly: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "End Time Reqquired";
                            } else {
                              return null;
                            }
                          },
                          controller: endTimeController,
                          suffixIcon: InkWell(
                            onTap: () {
                              showTimePicker(
                                barrierDismissible: false,
                                context: context,
                                initialTime: TimeOfDay.now(),
                              ).then((value) {
                                endTimeController.text =
                                    value?.format(context) ?? "";
                              });
                            },
                            child: Icon(Icons.alarm),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10),

              Text(
                "Color",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              Row(
                children: List.generate(
                  colors.length,
                  (index) => Padding(
                    padding: EdgeInsets.all(8),
                    child: InkWell(
                      onTap: () {
                        activeSelectedColor = index;
                        setState(() {});
                      },
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: colors[index],
                        child: activeSelectedColor == index
                            ? Icon(
                                Icons.check,
                                color: Colors.white,
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    if (fromKey.currentState?.validate() ?? false) {
                      if (activeSelectedColor == -1) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Error"),
                            content: Text("Please Choose Color"),
                          ),
                        );
                        return;
                      }

                      try {
                        await Hive.box<TaskModel>(AppString.taskBox).add(
                          TaskModel(
                            taskTitle:
                                widget.titlecontroller?.text ?? "",
                            descreption:
                                widget.descriptioncontroller?.text ?? "",
                            date: dateController.text,
                            startTime: startTimeController.text,
                            endTime: endTimeController.text,
                            status: "Todo",
                            color:
                                colors[activeSelectedColor].toARGB32(),
                          ),
                        );

                        Navigator.of(context).pop();
                      } catch (e) {
                        print(e);

                        if (!mounted) return;

                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Error"),
                            content: Text("Error Save Data: $e"),
                          ),
                        );
                      }
                    }
                  },
                  child: Text(
                    "Create Task",
                    style: TextStyle(fontSize: 30),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff4e5ae8),
                    disabledBackgroundColor: Color(0xff4e5ae8),
                    foregroundColor: Colors.white,
                    disabledForegroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
/**
 
import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_string.dart';
import 'package:flutter_application_1/models/task_model.dart';
import 'package:flutter_application_1/widgets/custom_add_task.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({
    super.key,
    this.titlecontroller,
    this.descriptioncontroller,
    this.datecontroller,
    this.starttimecontroller,
    this.endtimecontroller,
  });

  final TextEditingController? titlecontroller;
  final TextEditingController? descriptioncontroller;
  final TextEditingController? datecontroller;
  final TextEditingController? starttimecontroller;
  final TextEditingController? endtimecontroller;

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  List<Color> colors = [
    Color(0xff4E5AE8),
    Color(0xffff8746),
    Color(0xffff4667),
  ];

  int activeSelectedColor = -1;

  String date = "";
  String startTime = "";
  String endTime = "";

  GlobalKey<FormState> fromKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 245, 244, 244),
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
        padding: EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 16,
        ),
        child: Form(
          key: fromKey,
          child: Column(
            children: [
              Text(
                "Title",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              CustomAddTask(
                hintText: "Enter Title",
                readOnly: false,
                controller: widget.titlecontroller,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Title Reqquired";
                  } else {
                    return null;
                  }
                },
              ),

              SizedBox(height: 10),

              Text(
                "Description",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              CustomAddTask(
                hintText: "Enter Description",
                readOnly: false,
                controller: widget.descriptioncontroller,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Description Reqquired";
                  } else {
                    return null;
                  }
                },
                maxLine: 4,
              ),

              SizedBox(height: 10),

              Text(
                "Date",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              CustomAddTask(
                hintText: date.isEmpty ? "2003-11-1" : date,
                controller: widget.datecontroller,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Date Reqquired";
                  } else {
                    return null;
                  }
                },
                readOnly: true,
                suffixIcon: InkWell(
                  onTap: () {
                    showDatePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2028),
                      barrierDismissible: false,
                    ).then((value) {
                      if (value != null) {
                        setState(() {
                          date = DateFormat.yMMMd().format(value);
                          widget.datecontroller?.text = date;
                        });
                      }
                    });
                  },
                  child: Icon(Icons.date_range),
                ),
              ),

              SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "Start Time",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        CustomAddTask(
                          hintText:
                              startTime.isEmpty ? "09:08 PM" : startTime,
                          readOnly: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Start Time Reqquired";
                            } else {
                              return null;
                            }
                          },
                          controller: widget.starttimecontroller,
                          suffixIcon: InkWell(
                            onTap: () {
                              showTimePicker(
                                barrierDismissible: false,
                                context: context,
                                initialTime: TimeOfDay.now(),
                              ).then((value) {
                                if (value != null) {
                                  setState(() {
                                    startTime = value.format(context);
                                    widget.starttimecontroller?.text =
                                        startTime;
                                  });
                                }
                              });
                            },
                            child: Icon(Icons.alarm),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "End Time",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        CustomAddTask(
                          hintText:
                              endTime.isEmpty ? "09:08 PM" : endTime,
                          readOnly: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "End Time Reqquired";
                            } else {
                              return null;
                            }
                          },
                          controller: widget.endtimecontroller,
                          suffixIcon: InkWell(
                            onTap: () {
                              showTimePicker(
                                barrierDismissible: false,
                                context: context,
                                initialTime: TimeOfDay.now(),
                              ).then((value) {
                                if (value != null) {
                                  setState(() {
                                    endTime = value.format(context);
                                    widget.endtimecontroller?.text =
                                        endTime;
                                  });
                                }
                              });
                            },
                            child: Icon(Icons.alarm),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10),

              Text(
                "Color",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              Row(
                children: List.generate(
                  colors.length,
                  (index) => Padding(
                    padding: EdgeInsets.all(8),
                    child: InkWell(
                      onTap: () {
                        activeSelectedColor = index;

                        setState(() {});
                      },
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: colors[index],
                        child: activeSelectedColor == index
                            ? Icon(
                                Icons.check,
                                color: Colors.white,
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (fromKey.currentState?.validate() ?? false) {
                      if (activeSelectedColor == -1) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Error"),
                            content: Text("Please Choose Color"),
                          ),
                        );
                        return;
                      }

                      Hive.box<TaskModel>(AppString.taskBox).add(
                        TaskModel(
                          taskTitle:
                              widget.titlecontroller?.text ?? "",
                          descreption:
                              widget.descriptioncontroller?.text ?? "",
                          date:
                              widget.datecontroller?.text ?? "",
                          startTime:
                              widget.starttimecontroller?.text ?? "",
                          endTime:
                              widget.endtimecontroller?.text ?? "",
                          status: "TODO",
                          color:
                              colors[activeSelectedColor].toARGB32(),
                        ),
                      );

                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff4e5ae8),
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    "Create Task",
                    style: TextStyle(fontSize: 30),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

 */