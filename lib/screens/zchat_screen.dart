import 'package:flutter/material.dart';

import '../utils/colors.dart';

class ZChatScreen extends StatelessWidget {
  const ZChatScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      AppColors.background,

      body: SafeArea(

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 20),

              const Text(
                "ZChat",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              chatTile(
                "Emergency Team",
                "Fire detected nearby",
                "2 min ago",
              ),

              chatTile(
                "Medical Help",
                "Ambulance requested",
                "5 min ago",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget chatTile(
      String title,
      String subtitle,
      String time,
      ) {

    return Container(

      margin: const EdgeInsets.only(bottom: 20),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Row(

        children: [

          const CircleAvatar(
            radius: 28,
            backgroundColor: Colors.red,

            child: Icon(
              Icons.chat,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontWeight:
                    FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          Text(time),
        ],
      ),
    );
  }
}