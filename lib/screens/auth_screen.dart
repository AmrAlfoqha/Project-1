
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_string.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:flutter_application_1/widgets/custom_auth_elevated_button.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final ImagePicker picker = ImagePicker();

  XFile? photo;

  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
backgroundColor: Colors.white,      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          photo == null
              ? const CircleAvatar(
                  backgroundColor: Color(0xffB4AAAA),
                  radius: 90,
                  child: Icon(
                    Icons.person,
                    color: Color(0xff4E5AE8),
                    size: 150,
                  ),
                )
              : CircleAvatar(
                  backgroundColor: const Color(0xff121212),
                  radius: 90,
                  backgroundImage: FileImage(
                    File(photo!.path),
                  ),
                ),

          const SizedBox(height: 15),

          CustomAuthElevatedButton(
            text: "Upload From Camera",
            onPressed: () {
              openCamera();
            },
          ),

          const SizedBox(height: 15),

          CustomAuthElevatedButton(
            text: "Upload From Gallery",
            onPressed: () {
              openGallery();
            },
          ),

          const SizedBox(height: 15),

          const Divider(thickness: 2),

          const SizedBox(height: 15),

          TextFormField(
            controller: nameController,
            decoration: InputDecoration(
              hintText: "Enter your name",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xff4E5AE8),
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          CustomAuthElevatedButton(
            text: "Done",
            onPressed: () {
              if (photo == null) {
                return;
              }

              AddUser();
            },
          ),
        ],
      ),
    );
  }

   openCamera() async {
    photo = await picker.pickImage(
      source: ImageSource.camera,
    );

    if (!mounted) return;

    setState(() {});
  }

   openGallery() async {
    photo = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (!mounted) return;

    setState(() {});
  }

  AddUser() async {
    try {
      final box = Hive.box<userModel>(AppString.userBox);

      await box.clear();

      await box.add(
        userModel(
          image: photo!.path,
          name: nameController.text,
        ),
      );

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      showDialog(
        context: context,
        builder: (context) => const AlertDialog(
          title: Text("Error"),
          content: Text("Error Save Data"),
        ),
      );
    }
  }

  
}