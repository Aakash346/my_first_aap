import 'package:flutter/material.dart';
import 'package:my_first_aap/login_page.dart';
import 'package:my_first_aap/password.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp ({super.key});
  @override
  Widget build (BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => LoginPage(),
       '/password': (context) => password(),
      },

    );
  }
}