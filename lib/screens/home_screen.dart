import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_string.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/widgets/date_addtask.dart';
import 'package:flutter_application_1/widgets/date_container.dart';
import 'package:flutter_application_1/widgets/home_app_bar.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<userModel>(AppString.userBox);
    final user = box.getAt(0);

    return Scaffold(
      appBar: AppBar(
        title: HomeAppBar(
          user: user,
        ),
      ),
      backgroundColor: Colors.white,
      body: Column(
        //mainAxisAlignment: MainAxisAlignment.center,
        children: [
           SizedBox(height: 10),
          DateAddtask(),
           SizedBox(height: 10),
           Row(
            children: [

DateContainer(statusText: "21331"),
           
DateContainer(statusText: "21331"),
           
DateContainer(statusText: "21331"),
           
DateContainer(statusText: "21331"),
           
            ])
           ],
      ),
    );
  }
}
