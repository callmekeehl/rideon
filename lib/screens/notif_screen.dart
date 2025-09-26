import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rideon/constants/colors.dart';
import 'package:rideon/constants/icons_path.dart';

class NotifScreen extends StatelessWidget {
  const NotifScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;

    Widget _buildNotif(){
      return Container(
        padding: EdgeInsets.all(2),
        height: MediaQuery.of(context).size.height * 0.12,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            // car icon
            Container(
              padding: EdgeInsets.all(10),
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                  color: orangeColor,
                  shape: BoxShape.circle
              ),
              child: SvgPicture.asset(car, color: Colors.white,),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Bus en approche", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 22,),),
                Text("Votre bus Ligne 12 arrive dans 5\nminutes à l’arrêt Adidogomé.",
                  style: TextStyle(fontSize: 20),)
              ],
            )
          ],
        ),
      );
    }
    return Scaffold(
      backgroundColor: Colors.white,
      // appbar
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: SvgPicture.asset(left, height: 30,)),
        title: Row(
          children: [
            Text("Notifications", style: TextStyle(color: orangeAccent, fontWeight: FontWeight.w800, fontSize: 33),)
          ],
        ),
      ),
      body: Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20,),
            // today header text
            Text("Aujourd'hui", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),),

            SizedBox(height: 20,),

            // today notif
            ...List.generate(2, (index){
              return _buildNotif();
            }),

            SizedBox(height: 20,),
            // yesterday header text
            Text("Hier", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),),

            SizedBox(height: 20,),

            SizedBox(
              height: media.height /2.4,
              width: media.width,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ...List.generate(8, (index){
                      return _buildNotif();
                    }),
                  ],
                )
              )
            ),

          ],
        ),

      ),
    );
  }
}
