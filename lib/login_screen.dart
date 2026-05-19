import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF0B1014),
      appBar: AppBar(
        backgroundColor: Color(0XFF0B1014),
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.close, color: Colors.white)),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.more_vert, color: Colors.white))],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),

        child: Column(

          children: [
            Gap(40),
             Text("Enter your mobile number",
             textAlign: TextAlign.center,
             style: TextStyle(
               fontSize: 24,
               fontFamily: "Inter",
               color: Colors.white,
               fontWeight: FontWeight.w500
             ),),
            Gap(5),
            RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                    children: [
                      TextSpan(
                          text: "WhatsApp Will need to verify your phone number. Carrier changes may apply.",
                          style: TextStyle(color: Color(0XFF8E9699))
                      )
                    ]
                )

            ),
          ],
        ),
      ),
    );
  }
}
