import 'package:flutter/material.dart';

class DateContainer extends StatefulWidget {
  const DateContainer({super.key, this.isActive=false, required this.statusText, this.onTap});
final bool isActive;
final String statusText;
final void Function()? onTap;
  @override
  State<DateContainer> createState() => _DateContainerState();
}

class _DateContainerState extends State<DateContainer> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: (){
widget.onTap?.call();
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10,horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
             color: (widget.isActive)?Color(0xff4E5AE8):Color.fromARGB(255, 162, 158, 162),
          ),
          child: Center(
            child: Text(widget.statusText,style: TextStyle(
              color: Colors.white,
            ),),
            
          ),
        ),
      ),
    );
  }
}