import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/auth_screen.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    nextScreen();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Container(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /*Lottie.asset('assets/images/Form icon.json'),
                Text("Taskati",style: TextStyle(
                  fontSize: 40,
                  color: Colors.white,
                  fontWeight: FontWeight.bold
                  
                ),),
                */
                Transform.translate(
                  offset: const Offset(35, 0),
                  // assets/images/empty box3.json
                  child: Lottie.asset('assets/images/Form icon.json'),
                ),
                Text(
                  "Taskati",
                  style: TextStyle(
                    fontSize: 40,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "it's time to get organized",
                  style: TextStyle(
                    fontSize: 20,
                    color: const Color.fromARGB(255, 123, 106, 106),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void nextScreen() {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,  
        MaterialPageRoute(builder: ((context) => AuthScreen())),
      );
    });
  }
}
