import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:latlong2/latlong.dart';
import 'package:rideon/constants/colors.dart';
import 'package:rideon/constants/icons_path.dart';
import 'package:rideon/screens/bus_screen.dart';
import 'package:rideon/screens/notif_screen.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});


  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;


    List <Widget> _locList = [
      _buildArrival("Adidogomé", "10h05"),
      _buildArrival("Agoè-Assiyéyé", "10h20"),
      _buildArrival("Tokoin-Hôpital", "10h30"),
      _buildArrival("Bè-Kpota", "11h00"),

    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // bg container
          Container(
            decoration: BoxDecoration(
              color: Colors.white
            ),
          ),

          // Map container
          Container(
            height: media.height / 2.4,
            width: media.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
              color: Colors.green
            ),
            child: FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(6.1610833, 1.2683611), // current coordinate
                initialZoom: 15.0,
              ),
              children: [
                TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.yourcompany.yourapp'
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: LatLng(6.1610833, 1.2683611),
                      width: 80,
                      height: 80,
                      child: Icon(
                        Icons.location_pin,
                        color: Colors.red,
                        size: 40,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),


          // destination container
          Positioned(
            top: media.height /2.37,
              right: media.width * 0.03,
              left: media.width * 0.03,

              child: Stack(
                children: [
                  Container(
                    height: media.height * 0.15,
                    width: media.width,
                    padding: EdgeInsets.only(left: 20, right: 20),
                    decoration: BoxDecoration(
                        color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          spreadRadius: 2,
                          offset: Offset(1, 5)
                        )
                      ]
                    ),
                    // destination info and price info
                    child: Column(
                      children: [
                        //destination row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            // departure container + hour
                            Container(
                              height: media.height * 0.10,
                              width: media.width /3.7,
                              margin: EdgeInsets.only(left: 10),
                              decoration: BoxDecoration(
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  // departure and hour column
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text("Départ", style: TextStyle(fontSize: 18, fontFamily: "Poppins", fontWeight: FontWeight.w900),),
                                      Text("10h10", style: TextStyle(fontSize: 18, fontFamily: "Poppins"),)
                                    ],
                                  ),
                                  SvgPicture.asset(location, height: 30,)
                                ],
                              ),
                            ),
                            // Duration container + min
                            Container(
                              height: media.height * 0.10,
                              width: media.width /3.7,
                              decoration: BoxDecoration(
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  // departure and hour column
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text("Durée", style: TextStyle(fontSize: 18, fontFamily: "Poppins", fontWeight: FontWeight.w900),),
                                      Text("30 min", style: TextStyle(fontSize: 18, fontFamily: "Poppins"),)
                                    ],
                                  ),
                                  SvgPicture.asset(location, height: 30, color: orangeAccent,)
                                ],
                              ),
                            ),
                            // Arrival container + hour
                            Container(
                              height: media.height * 0.10,
                              width: media.width /3.7,
                              decoration: BoxDecoration(
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  // departure and hour column
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text("Arrivée", style: TextStyle(fontSize: 18, fontFamily: "Poppins", fontWeight: FontWeight.w900),),
                                      Text("10h35", style: TextStyle(fontSize: 18, fontFamily: "Poppins"),)
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                        // price row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text("Prix : ", style: TextStyle(fontSize: 18, fontFamily: "Poppins", fontWeight: FontWeight.bold),),
                                Text("15000 Frs", style: TextStyle(fontSize: 18, fontFamily: "Poppins", fontWeight: FontWeight.bold, color: orangeAccent))
                              ],
                            ),
                            Row(
                              children: [
                                Text("Place disponible : ", style: TextStyle(fontSize: 18, fontFamily: "Poppins", fontWeight: FontWeight.bold),),
                                Text("50", style: TextStyle(fontSize: 18, fontFamily: "Poppins", fontWeight: FontWeight.bold, color: orangeAccent))
                              ],
                            )
                          ],
                        )
                      ],
                    ),
                  )
                ],
              )
          ),

          // arrivals list
          Positioned(
            bottom: 0,
              child: Container(
                height: media.height /2.4,
                width: media.width,
                decoration: BoxDecoration(
                ),
                child: Padding(padding: EdgeInsets.only(left: 8, right: 8, top: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Liste des arrêts", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: orangeAccent),),

                              // scroll list container
                              Container(
                                height: media.height / 3,
                                width: media.width,
                                padding: EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: Colors.white
                                ),
                                child: ListView.builder(
                                  itemCount: _locList.length,
                                  scrollDirection: Axis.vertical,
                                    itemBuilder: (context, int index) {
                                    return _locList[index];
                                    })
                                ),
                            ],
                          ),
                ),
              )),
          
          // App bar
          
          Positioned(
            top: media.height * 0.03,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                height: media.height * 0.1,
                width: media.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //back button
                    Container(
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey.shade400
                      ),
                      child: IconButton(
                          onPressed: (){
                            Navigator.pop(context);
                          },
                          icon: SvgPicture.asset(left, height: 30, color: Colors.black,)),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        //share button
                        Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: orangeAccent
                          ),
                          child: IconButton(
                              onPressed: (){},
                              icon: SvgPicture.asset(share, height: 30, color: Colors.white,)),
                        ),
                        SizedBox(width: 10,),
                        // notification button
                        Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: orangeAccent
                          ),
                          child: IconButton(
                              onPressed: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=> NotifScreen()));
                              },
                              icon: Icon(Icons.notifications)),
                        )
                      ],
                    )
                  ],
                ),
              )),

          // buy ticket Container
          Positioned(
            top: media.height / 3,
            right: media.width * 0.04,
              child: Container(
                height: media.height * 0.06,
                width: media.width / 2,
                decoration: BoxDecoration(
                    color: orangeAccent,
                  borderRadius: BorderRadius.circular(10)
                ),
                child: TextButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> BusScreen()));
                    },
                    child: Text("Acheter le ticket", style: TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold),)),
              ),)
          
        ],
      ),
    );
  }

  Widget _buildArrival(String location, String hour){

    return Container(
      height: MediaQuery.of(context).size.height / 10,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: Colors.white,
          /*boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.2),
                offset: Offset(5, 5),
                blurRadius: 2,
                spreadRadius: 0.3
            )
          ]*/
      ),
      child: Row(
        children: [
          Column(
            children: [
              // divider
              Container(
                width: 2,               // thin width
                height: MediaQuery.of(context).size.height / 16,            // height of the line
                color: Colors.black,    // line color
              ),
              // orange dot
              Container(
                height: 20,
                width: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: orangeAccent
                ),
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(location, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),),
              Text(hour, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),)
            ],
          ),
          Spacer()
        ],
      ),
    );
  }
}
