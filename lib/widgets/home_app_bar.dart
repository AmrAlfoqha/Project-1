import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_string.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/screens/auth_screen.dart';
import 'package:flutter_application_1/screens/profile_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key, this.user});
    final userModel?user;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Column(
          children: [
            Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis
              ,"Hello,${user?.name??" "}",style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xff4E5AE8),
            ),),
            Text("Have A Nice Day",style: TextStyle(
              fontSize: 18,
            ),)
          ],
        )),

        InkWell(
          onTap:(){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileScreen()));
          },
          child: CircleAvatar(
            radius: 25,
            backgroundImage: ((user!=null) && (user!.image.isNotEmpty))?FileImage(File(user!.image)):null,
             backgroundColor: Color(0xff121212),        
          ),

        ),

         IconButton(onPressed: (){
          Hive.box<userModel>(AppString.userBox).clear();
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>AuthScreen()), (r)=>false);
         }, icon: Icon(Icons.logout,color: Colors.red,)),
      ],
    );
  }
}