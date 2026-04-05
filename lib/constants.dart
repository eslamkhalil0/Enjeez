import "package:flutter/material.dart";

///Colors
const Color mainColorYellow = Color(0xffFFA32C);
const Color secondColorYellow = Color(0xffFFF675);
const Color secondColorBlue = Color(0xff0050A6);
const Color mainColorLightBlue = Color(0xffA8D6FF);
const Color mainColorLightBlue2 = Color(0xffF6F9FF);
const Color secondColorLightBlue = Color(0xffF6F9FF);
const Color mainColorLightBlack = Color(0xff0D0D0D);
const Color bgColorWhite = Color(0xffFFFFFF);
const Gradient linearGradBlue = LinearGradient(
  colors: [
    Color(0xff65ACCE),
    Color(0xff5A8BFF)],
    begin: Alignment.bottomRight,
    end: Alignment.topLeft);
const Gradient linearGradYellow = LinearGradient(
  colors: [
    Color.fromARGB(250, 188, 138, 0), 
    Color.fromARGB(230, 188, 138, 0),
    Color.fromARGB(1, 188, 138, 0),
    Color.fromARGB(5, 137, 142, 0),
    ]);
const Gradient linearGradYellow2 = LinearGradient(
  colors: [
    Color(0xffff8e2a05), 
    Color(0xfffa906c09), 
    Color(0xffbc8a00),
    ],
    begin: Alignment.bottomRight,
    end: Alignment.topLeft);

const Gradient linearGradYellow3 = LinearGradient(
  colors: [
    Color(0xffFFF675), 
    Color(0xffFFE3A3), 
    Color(0xffFFE0AA),
    ],
    begin: Alignment.bottomRight,
    end: Alignment.topLeft);

///Texts
TextStyle mainText(
  double fnSize,
  Color clr,
  FontWeight fontWeight
){
  return TextStyle(
    fontFamily: "Inter",
    fontSize: fnSize,
    color: clr,
    fontWeight: fontWeight
  );
}

//containers
Widget flightsContainer(
  IconData icd,
  String frmTo,
  String destination,
  double ht,
  Function() fn,
  BoxDecoration boxDecoration
){
  return   GestureDetector(
    onTap: fn,
    child: Container(
                height: ht,
                margin: EdgeInsets.only(top: 8),
                decoration: boxDecoration,
                child: Row(
                  children: [
                    SizedBox(width: 15,),
                    Icon(icd, color: secondColorBlue,),
                    SizedBox(width: 15,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(frmTo, style: mainText(12, secondColorBlue, FontWeight.w300),),
                        Text(destination, style: mainText(12, Colors.black, FontWeight.w500),),
                      ],
                    )
                  ],
                ),
    ),
  );
}

Widget shadowContainer(
  double ht,
  double wt,
  Widget childName
){
  return Container(
              height: ht,
              width: wt,
              margin: EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: mainColorLightBlue2,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey,
                            blurRadius: 2
                          )
                        ]
                      ),
              child: childName
  );
}

Widget gradientContainer(
  double ht,
  double wt,
  Widget childName
){
  return Container(
              height: ht,
              width: wt,
              margin: EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: mainColorLightBlue2,
                         gradient: linearGradYellow3,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey,
                            blurRadius: 2
                          )
                        ]
                      ),
              child: childName
  );
}

Widget gradientContainerBlue(
  double ht,
  double wt,
  Widget childName
){
  return Container(
              height: ht,
              width: wt,
              margin: EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: mainColorLightBlue2,
                         gradient: linearGradBlue,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey,
                            blurRadius: 2
                          )
                        ]
                      ),
              child: childName
  );
}
///Dialog

class DialogPage extends StatelessWidget {
 const DialogPage ({super.key});
 @override
 Widget build(BuildContext context) {
   return AlertDialog(
     shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
     backgroundColor: Color.fromARGB(136, 255, 164, 44),
     surfaceTintColor: mainColorYellow,
     insetPadding: EdgeInsets.zero,
     title: Align(
       alignment: Alignment.topRight,
       child: GestureDetector(
         child: const Icon(
           Icons.cancel_outlined,
           color: Colors.white,
         ),
         onTap: () {
           Navigator.of(context).pop();
         },
       ),
     ),
     content: SizedBox(
       width: MediaQuery.of(context).size.width,
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
         children: [
          Icon(
            Icons.location_on,
            size: 48,
            color: bgColorWhite,
          ),
           SizedBox(height: 12),
           GestureDetector(
            onTap: (){},
             child: Container(
              height: 48,
              width: 313,
              decoration: BoxDecoration(
                color: bgColorWhite,
                borderRadius: BorderRadius.circular(24)
              ),
               child: Center(
                 child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                   children: [
                     Text(
                       'Choose your location',
                       style: TextStyle(
                         fontSize: 18,
                         color: secondColorBlue,
                         fontFamily: "Inter",
                         fontWeight: FontWeight.w200,
                       ),
                       textAlign: TextAlign.center,
                     ),
                     Icon(
                      Icons.arrow_right,
                      color: secondColorBlue,)
                   ],
                 ),
               ),
             ),
           ),
         ],
       ),
     ),
   );
 }
}

//airports example list
List<String> airports = [
"Aalborg	Denmark	AAL",
"Aalesund	Norway	AES",
"Aarhus	Denmark	AAR",
"Abbotsford, BC	Canada	YXX",
"Aberdeen 	Scotland	ABZ",
"Aberdeen, SD 	USA 	ABR",
"Abidjan	Ivory Coast	ABJ",
"Abilene, TX 	USA 	ABI",
"Abu Dhabi	United Arab Emirates	AUH",
"Abuja	Nigeria	ABV",
"Acapulco	Mexico	ACA",
"Accra	Ghana	ACC",
"Adana	Turkey	ADA",
"Addis Ababa	Ethiopia	ADD",
"Adelaide, S.A.	Australia	ADL",
"Aden	Yemen	ADE",
];