import 'package:flutter/material.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFFF5F5F5),

      appBar: AppBar(

        backgroundColor: Colors.white,

        elevation: 0,

        title: const Text(
          "Nearby Alerts",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            Container(

              height: 250,

              decoration: BoxDecoration(

                borderRadius:
                BorderRadius.circular(25),

                image: const DecorationImage(

                  image: NetworkImage(
                    "https://images.unsplash.com/photo-1524661135-423995f22d0b",
                  ),

                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 25),

            emergencyCard(
              "Fire Emergency",
              "1.2 km away",
              Colors.red,
            ),

            const SizedBox(height: 15),

            emergencyCard(
              "Medical Emergency",
              "2.4 km away",
              Colors.orange,
            ),

            const SizedBox(height: 15),

            emergencyCard(
              "Women Safety Alert",
              "0.8 km away",
              Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget emergencyCard(
      String title,
      String distance,
      Color color,
      ) {

    return Container(

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),

        boxShadow: [

          BoxShadow(
            color:
            Colors.black.withOpacity(0.05),

            blurRadius: 10,
          ),
        ],
      ),

      child: Row(

        children: [

          CircleAvatar(
            backgroundColor: color,

            child: const Icon(
              Icons.warning,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  title,

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  distance,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}