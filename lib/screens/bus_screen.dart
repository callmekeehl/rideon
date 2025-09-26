import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/colors.dart';
import '../constants/icons_path.dart';

class BusScreen extends StatelessWidget {
  const BusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;

    Widget _buildNotif(
        String bus, String hour, String distance, String location) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // icon
            Container(
              padding: const EdgeInsets.all(10),
              height: 60,
              width: 60,
              decoration: const BoxDecoration(
                color: orangeColor,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(car, color: Colors.white),
            ),
            const SizedBox(width: 16),
            // info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(bus,
                      style: const TextStyle(
                          fontWeight: FontWeight.w800, fontSize: 20)),
                  const SizedBox(height: 4),
                  Text(location, style: const TextStyle(fontSize: 16)),
                  Text("$distance km de vous",
                      style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(hour, style: const TextStyle(fontSize: 16)),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: orangeAccent,
                        ),
                        child: const Text(
                          "Choisir ce bus",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      );
    }

    List<Widget> _busList = [
      _buildNotif("Bus N 12", "10h05", "2", "Adidogomè - Tokoin-Hôpital"),
      _buildNotif("Bus N 7", "10h20", "1", "Adidogomè - GTA"),
      _buildNotif("Bus N 68", "10h45", "5", "Adidogomè - Tokoin"),
      _buildNotif("Bus N 99", "11h00", "8", "Adidogomè - Kpota-Agip"),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: orangeColor,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: SvgPicture.asset(left, height: 30, color: Colors.white),
        ),
        title: const Text(
          "Où souhaitez-vous aller ?",
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.w800, fontSize: 22),
        ),
      ),
      body: Stack(
        children: [
          // header orange
          Container(
            height: media.height / 4,
            decoration: const BoxDecoration(
              color: orangeColor,
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(30),
                  bottomLeft: Radius.circular(30)),
            ),
          ),

          // contenu
          Column(
            children: [
              const SizedBox(height: 30),

              // destination card
              Padding(
                padding: EdgeInsets.symmetric(horizontal: media.width * 0.08),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            decoration: const BoxDecoration(
                                color: orangeAccent, shape: BoxShape.circle),
                            height: 20,
                            width: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                prefixText: "De :",
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 8, ),
                        height: 30,
                        width: 2,
                        color: Colors.black,
                      ),
                      Row(
                        children: [
                          Container(
                            decoration: const BoxDecoration(
                                color: orangeAccent, shape: BoxShape.circle),
                            height: 20,
                            width: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                prefixText: "À :",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 100),

              // titre
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Recommandation de bus",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // liste des bus
              Expanded(
                child: ListView.builder(
                  itemCount: _busList.length,
                  itemBuilder: (context, index) => _busList[index],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
