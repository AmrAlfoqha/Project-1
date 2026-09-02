import 'package:flutter/material.dart';

class CustomAddTask extends StatelessWidget {
  const CustomAddTask({super.key, this.controller, this.validator,  this.readOnly=true, this.maxLine=1, this.suffixIcon, required this.hintText});
final TextEditingController? controller;
final String? Function(String?)? validator;
 final bool readOnly;
 final int maxLine;
 final Widget? suffixIcon; 
 final String hintText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
          controller:controller ,
          readOnly: readOnly,
          maxLines: maxLine,
          validator:validator??(value)
          {
               if(value==null || value.isEmpty)
                  {return "This Feild Is Required ";
                  }
                  return null;    
          } ,
          decoration: InputDecoration(
            suffixIcon:suffixIcon  ,
            hintText:hintText ,
            enabledBorder: OutlineInputBorder(),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff4E5AE8))
            ),
          ),
    );
  }
}