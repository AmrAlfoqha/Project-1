//import 'package:flutter/widgets.dart';
import 'package:hive/hive.dart';

part'user_model.g.dart';
@HiveType(typeId: 0)

class userModel extends HiveObject{
@HiveField(0)
  String name;
@HiveField(1)
  String image;
   userModel({required this.image,required this.name});
}