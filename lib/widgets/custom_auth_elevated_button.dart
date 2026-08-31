import 'package:flutter/material.dart';

class CustomAuthElevatedButton extends StatelessWidget {

final String text ;  
final void Function()? onPressed;
  const CustomAuthElevatedButton({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      
      style:ElevatedButton.styleFrom(
          backgroundColor: Color(0xff4E5AE8),
          foregroundColor: Colors.white,
          shape:RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)) 
      ) ,
      
      onPressed:onPressed, child:Text(text,style: TextStyle(
      fontSize: 20,
      color: Colors.white,
    ),)) ;
  }
}