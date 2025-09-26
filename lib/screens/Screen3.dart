import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:rideon/constants/icons_path.dart';
import 'package:rideon/constants/images_path.dart';
import 'package:rideon/constants/colors.dart';
import 'package:rideon/screens/Screen3.dart';
import 'package:rideon/screens/home_screen.dart';

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Container(
          padding: EdgeInsets.all(8),
          child: IconButton(
              onPressed: (){
                Navigator.pop(context);
              },
              icon: SvgPicture.asset(left)),
        ),
        actions: [
          TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeScreen()));

              },
              child: Text("Skip", style: TextStyle(color: Colors.black, fontFamily: "Poppins", fontSize: 20, fontWeight: FontWeight.bold),))
        ],
      ),
      body: Padding(padding: EdgeInsets.symmetric(horizontal: 7.5),
        child: Center(
          child: Column(
            children: [
              Container(
                height: media.height /3,
                width: media.width,
                decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage(image3), fit: BoxFit.cover)
                ),
              ),

              // text container
              Container(
                height: media.height /4,
                width: media.width,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("Paiements sans effort",
                      style: TextStyle(color: orangeColor, fontFamily: 'Poppins', fontWeight: FontWeight.bold, fontSize: 23),),

                    Text("Nos options de paiement numérique intégrées rendront votre trajet en bus plus facile. Plus besoin de courir pour trouver de la monnaie.",
                      style: TextStyle(fontFamily: "Poppins", fontSize: 20, letterSpacing: -0.4),)
                  ],
                ),
              ),
              SizedBox(height: 30,),
              // dot containt
              Container(
                height: 10,
                width: 40,
                // dot row
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 8,
                      width: 8,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: orangeAccent
                      ),
                    ),
                    Container(
                      height: 8,
                      width: 8,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: orangeAccent
                      ),
                    ),
                    Container(
                      height: 8,
                      width: 8,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black
                      ),
                    )
                  ],
                ),
              ),
              Expanded(child: Container()),
              SafeArea(child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                        color: orangeColor,
                        shape: BoxShape.circle
                    ),
                    child: IconButton(
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
                        },
                        icon: SvgPicture.asset(right, color: Colors.white,)),
                  )
                ],
              ))
            ],
          ),
        ),
      ),
    );
  }
}
