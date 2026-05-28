import 'package:flutter/material.dart';

import '../utils/colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      AppColors.background,

      body: SafeArea(

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(

            children: [

              const SizedBox(height: 30),

              const CircleAvatar(
                radius: 60,
                backgroundColor: Colors.red,

                child: Icon(
                  Icons.person,
                  size: 70,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Barun Rout",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Failsafe M2M User",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 40),

              profileTile(
                Icons.email,
                "barun@example.com",
              ),

              profileTile(
                Icons.phone,
                "+91 9876543210",
              ),

              profileTile(
                Icons.location_on,
                "Odisha, India",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget profileTile(
      IconData icon,
      String text,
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

          Icon(
            icon,
            color: Colors.red,
          ),

          const SizedBox(width: 20),

          Text(
            text,
            style: const TextStyle(
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}