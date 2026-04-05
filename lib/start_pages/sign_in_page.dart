import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:russku_application/constants.dart';
import 'package:russku_application/start_pages/boarding_page.dart';


class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: mainColorYellow,
              gradient: linearGradYellow2
            ),
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("images/bg1.png"),
                  opacity: .2,
                  fit: BoxFit.cover)
              ),
            ),
          ),
          Positioned(
            bottom: 1,
            left: 50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("""Hello there,\nWelcome\nOnboard!""",
                  style: mainText(32, bgColorWhite, FontWeight.w400),),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> BoardingPage()));
                  },
                  child: Container(
                    height: 52,
                    width: 327,
                    decoration: BoxDecoration(
                      color: bgColorWhite,
                      borderRadius: BorderRadius.circular(34)
                    ),
                    child: Center(
                      child: Text(
                        "Sign In",
                        style: mainText(18, secondColorBlue, FontWeight.w300),
                        ), ),),
                ),
                SizedBox(height: 15,),
                GestureDetector(
                  onTap: (){
                    
                  },
                  child: Container(
                    height: 52,
                    width: 327,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: bgColorWhite,
                        width: 1
                      ),
                      borderRadius: BorderRadius.circular(34)
                    ),
                    child: Center(
                      child: Text(
                        "Create Account",
                        style: mainText(18, bgColorWhite, FontWeight.w300),
                        ), ),),
                ),
                SizedBox(height: 15,),
                Container(
                  width: 327,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                          "More Options",
                          style: mainText(18, bgColorWhite, FontWeight.w200),
                          ),
                      Text(
                          "Browse as a guest",
                          style: mainText(15, Color(0xffB2B2B2), FontWeight.w200),
                          ),
                    ],),
                ),
                SizedBox(height: 15,),
                Container(
                  height: 159,
                  width: 319,
                  child: Text(
                          "By tapping Continue a user linked agreements and then must click the “Agree and Continue” box which further makes it clear to the user that an agreement is taking place.",
                          style: mainText(14, bgColorWhite, FontWeight.w300),
                          ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Text("RUSSKU.COM", style: mainText(16, bgColorWhite, FontWeight.w200),),
          ),
        ],
      ),
    );
  }
}