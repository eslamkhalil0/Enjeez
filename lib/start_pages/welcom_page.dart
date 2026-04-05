import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter/widgets.dart";
import "package:russku_application/constants.dart";
import "package:russku_application/start_pages/sign_in_page.dart";


class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  
  Widget build(BuildContext context) {
    return 
    Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> SignInPage()));
              },
              child: Container(
                height: 270.99,
                width: 319.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(65.35),
                  image: DecorationImage(
                    image: AssetImage("images/logo.png")
                  )
                ),
              ),
            ),
            Text("Your One-Stop Booking App.",
            style: mainText(24, secondColorBlue, FontWeight.w300),)
          ],),
      ),
    );
  }
}