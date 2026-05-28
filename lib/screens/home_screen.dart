import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../services/location_service.dart';
import '../services/mqtt_service.dart';

import '../utils/colors.dart';
import '../widgets/custom_bottom_nav.dart';

import 'contacts_screen.dart';
import 'profile_screen.dart';
import 'map_screen.dart';
import 'ai_screen.dart';
import 'receiver_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  int currentIndex = 0;

  bool sosActivated = false;

  Position? currentPosition;

  String locationText =
      "Fetching location...";

  @override
  void initState() {

    super.initState();

    loadLocation();

    MqttService.connect();
  }

  Future<void> loadLocation() async {

    Position? position =
    await LocationService
        .getCurrentLocation();

    if (position != null) {

      setState(() {

        currentPosition = position;

        locationText =
        "Lat: ${position.latitude.toStringAsFixed(4)} | "
            "Lng: ${position.longitude.toStringAsFixed(4)}";
      });

    } else {

      setState(() {

        locationText =
        "Location permission denied";
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    List<Widget> screens = [

      sosHomeUI(),

      const ContactsScreen(),

      const AiScreen(),

      const MapScreen(),

      const ProfileScreen(),
    ];

    return Scaffold(

      backgroundColor:
      AppColors.background,

      body: screens[currentIndex],

      bottomNavigationBar:
      CustomBottomNav(

        currentIndex: currentIndex,

        onTap: (index) {

          setState(() {

            currentIndex = index;
          });
        },
      ),
    );
  }

  Widget sosHomeUI() {

    return SafeArea(

      child: SingleChildScrollView(

        child: Padding(

          padding:
          const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  const Text(

                    "SafeZ",

                    style: TextStyle(
                      fontSize: 34,
                      fontWeight:
                      FontWeight.bold,
                      color:
                      AppColors.black,
                    ),
                  ),

                  Row(

                    children: [

                      topIcon(
                        Icons.notifications_none,
                      ),

                      const SizedBox(width: 10),

                      topIcon(
                        Icons.help_outline,
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 35),

              const Text(

                "Hi, George!",

                style: TextStyle(
                  fontSize: 38,
                  fontWeight:
                  FontWeight.w500,
                  color:
                  AppColors.black,
                ),
              ),

              const SizedBox(height: 25),

              Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  contactAvatar(
                    "K",
                    Colors.orange,
                  ),

                  contactAvatar(
                    "A",
                    Colors.redAccent,
                  ),

                  contactAvatar(
                    "R",
                    Colors.deepOrange,
                  ),

                  contactAvatar(
                    "J",
                    Colors.teal,
                  ),
                ],
              ),

              const SizedBox(height: 50),

              Center(

                child: GestureDetector(

                  onTap: () {

                    setState(() {

                      sosActivated = true;
                    });

                    showDialog(

                      context: context,

                      builder: (context) {

                        return AlertDialog(

                          shape:
                          RoundedRectangleBorder(

                            borderRadius:
                            BorderRadius.circular(25),
                          ),

                          title: const Row(

                            children: [

                              Icon(
                                Icons.warning,
                                color:
                                Colors.red,
                              ),

                              SizedBox(width: 10),

                              Text(
                                "Emergency Alert",
                              ),
                            ],
                          ),

                          content: const Text(

                            "SOS signal prepared.\nNearby devices will receive the alert.",

                            style: TextStyle(
                              fontSize: 16,
                            ),
                          ),

                          actions: [

                            TextButton(

                              onPressed: () {

                                Navigator.pop(context);
                              },

                              child: const Text(
                                "Cancel",
                              ),
                            ),

                            ElevatedButton(

                              style:
                              ElevatedButton.styleFrom(

                                backgroundColor:
                                Colors.red,
                              ),

                              onPressed: () {

                                MqttService.sendSOS(

                                  "🚨 EMERGENCY SOS ACTIVATED",
                                );

                                Navigator.pop(context);

                                ScaffoldMessenger.of(
                                    context)

                                    .showSnackBar(

                                  const SnackBar(

                                    content: Text(
                                      "Emergency SOS Activated",
                                    ),
                                  ),
                                );
                              },

                              child: const Text(
                                "Send SOS",
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },

                  child:
                  AnimatedContainer(

                    duration:
                    const Duration(
                      milliseconds: 400,
                    ),

                    width:
                    sosActivated
                        ? 260
                        : 240,

                    height:
                    sosActivated
                        ? 260
                        : 240,

                    decoration:
                    BoxDecoration(

                      shape:
                      BoxShape.circle,

                      gradient:
                      const RadialGradient(

                        colors: [

                          Color(0xFFFFB4A9),

                          Color(0xFFFF6B57),
                        ],
                      ),

                      boxShadow: [

                        BoxShadow(

                          color: Colors.red
                              .withOpacity(0.45),

                          blurRadius: 50,
                          spreadRadius: 12,
                        ),
                      ],
                    ),

                    child: Center(

                      child: Container(

                        width: 150,
                        height: 150,

                        decoration:
                        const BoxDecoration(

                          shape:
                          BoxShape.circle,

                          color:
                          AppColors.primary,
                        ),

                        child: const Column(

                          mainAxisAlignment:
                          MainAxisAlignment.center,

                          children: [

                            Icon(

                              Icons.sos,

                              size: 50,

                              color:
                              Colors.white,
                            ),

                            SizedBox(height: 10),

                            Text(

                              "SOS",

                              style: TextStyle(

                                color:
                                Colors.white,

                                fontSize: 28,

                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Center(

                child: Text(

                  sosActivated

                      ? "Emergency signal is ready"

                      : "Your SOS will be sent to nearby devices",

                  textAlign:
                  TextAlign.center,

                  style: const TextStyle(

                    fontSize: 16,

                    color:
                    AppColors.black,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              Center(

                child: Container(

                  padding:
                  const EdgeInsets.all(15),

                  decoration:
                  BoxDecoration(

                    color:
                    Colors.white,

                    borderRadius:
                    BorderRadius.circular(20),
                  ),

                  child: Row(

                    mainAxisSize:
                    MainAxisSize.min,

                    children: [

                      const Icon(

                        Icons.location_on,

                        color: Colors.red,
                      ),

                      const SizedBox(width: 10),

                      Flexible(

                        child: Text(

                          locationText,

                          style: const TextStyle(
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(

                width: double.infinity,

                child: ElevatedButton(

                  style:
                  ElevatedButton.styleFrom(

                    backgroundColor:
                    Colors.red,

                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 18,
                    ),
                  ),

                  onPressed: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder: (_) =>
                        const ReceiverScreen(),
                      ),
                    );
                  },

                  child: const Text(

                    "OPEN SOS RECEIVER",

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 16,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget topIcon(IconData icon) {

    return Container(

      padding:
      const EdgeInsets.all(10),

      decoration: BoxDecoration(

        color: Colors.white,

        shape: BoxShape.circle,

        boxShadow: [

          BoxShadow(

            color:
            Colors.black.withOpacity(0.05),

            blurRadius: 10,
          ),
        ],
      ),

      child: Icon(

        icon,

        color:
        AppColors.black,
      ),
    );
  }

  Widget contactAvatar(
      String text,
      Color color,
      ) {

    return Column(

      children: [

        CircleAvatar(

          radius: 32,

          backgroundColor: color,

          child: Text(

            text,

            style: const TextStyle(

              color: Colors.white,

              fontSize: 24,

              fontWeight:
              FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 8),

        Text(

          text,

          style: const TextStyle(

            color:
            AppColors.black,

            fontSize: 16,
          ),
        ),
      ],
    );
  }
}