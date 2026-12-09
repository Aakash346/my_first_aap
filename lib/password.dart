import 'package:flutter/material.dart';

class password extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Scaffold(
    body:  Column(
        children: [
          SizedBox(
            height:170,
          ),
          Image.asset(
                'assets/password-pag-img.png',
          ),
          SizedBox(
            height:20,
          ),
          Text("Enter the password",
          style: TextStyle(
            color: Colors.black,
            fontSize:20
          ),
          ),
          SizedBox(
            height:20,
          ),
          Text("It looks like you already have an account in this\nnumber. Please enter the password to proceed"),

        ],
      ),
  
    );
  }
}