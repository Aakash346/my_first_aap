import 'package:flutter/material.dart';
import 'package:my_first_aap/password.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CHANGE: 156 se 60. Upar bahut khali jagah thi, ab kam.
            SizedBox(height: 60),
            Image.asset(
              'assets/Login-pag1.png',
              width: double.infinity,
              fit: BoxFit.fitWidth,
            ),
            SizedBox(height: 40),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Enter your mobile number",
                style: TextStyle(fontSize: 20, color: Colors.black),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              // CHANGE: \n hataya. Manual \n se line beech me toot jati hai,
              // Flutter screen ke hisaab se khud line todta hai.
              child: Text(
                "We need to verify you. We will send you a one time verification code.",
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextFormField(
                keyboardType: TextInputType.phone,
                // ADD: 10 se zyada digit nahi likh paoge.
                // Ye na ho to koi bhi lamba number daal dega.
                maxLength: 10,
                decoration: InputDecoration(
                  // ADD: box ka naam. Isse user ko pata chalta hai
                  // ki yahan kya likhna hai.
                  labelText: 'Mobile number',
                  labelStyle: TextStyle(color: Colors.grey),
                     // label ka color jab click karke upar chala jaye

  
                  hintText: 'Enter 10 digit number',
                  prefixIcon: Icon(Icons.phone),

                  // ADD: normal halat ka border (click se pehle).
                  // Ye na ho to default design aata hai.
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey),
                  ),

                  // ADD: click karke likhte waqt ka border.
                  // Ye na ho to click par theme ka default (blue/purple)
                  // color aata hai, tumhara orange nahi.
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.orange, width: 2),
                  ),
                  // HATAYA: purana border. Ab enabledBorder aur
                  // focusedBorder dono kaam kar rahe hain.
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:20),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(context,
                  MaterialPageRoute(
                    builder:(context)=> password())
                  );
                },
                child: Container(
                  height: 48,
                 width: double.infinity, // poori width lo (padding ke andar tak)
                alignment: Alignment.center, // text beech me
                 decoration:BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                   color: Color(0xFF5EC401), // #5EC401 ka green
                 ) ,
                 child: Text("Nest",
                 style: TextStyle(
                  fontSize:20,
                  color:Colors.white
                 ),),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}