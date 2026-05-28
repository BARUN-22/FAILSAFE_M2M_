import 'package:flutter/material.dart';

import 'package:geolocator/geolocator.dart';

import '../services/text_preprocessing.dart';
import '../services/api_service.dart';
import '../services/mqtt_service.dart';

class AiScreen extends StatefulWidget {

  const AiScreen({super.key});

  @override
  State<AiScreen> createState() =>
      _AiScreenState();
}

class _AiScreenState
    extends State<AiScreen> {

  final TextEditingController
  messageController =
  TextEditingController();

  String originalText = "";

  String cleanedText = "";

  List<String> tokens = [];

  String prediction = "";

  double confidence = 0;

  bool isLoading = false;

  Position? currentPosition;

  @override
  void initState() {

    super.initState();

    MqttService.connect();

    getLocation();
  }

  Future<void> getLocation() async {

    bool serviceEnabled;

    LocationPermission permission;

    serviceEnabled =
    await Geolocator
        .isLocationServiceEnabled();

    if (!serviceEnabled) {

      return;
    }

    permission =
    await Geolocator
        .checkPermission();

    if (permission ==
        LocationPermission.denied) {

      permission =
      await Geolocator
          .requestPermission();
    }

    currentPosition =
    await Geolocator
        .getCurrentPosition();
  }

  Future<void> processMessage() async {

    originalText =
        messageController.text;

    cleanedText =
        TextPreprocessing.cleanText(
            originalText);

    tokens =
        TextPreprocessing.tokenize(
            cleanedText);

    setState(() {

      isLoading = true;
    });

    final result =
    await ApiService.analyzeMessage(
      cleanedText,
    );

    if (result != null) {

      prediction =
      result["prediction"];

      confidence =
      result["confidence"];

      if (prediction == "Emergency") {

        String latitude =

            currentPosition?.latitude
                .toString() ?? "0";

        String longitude =

            currentPosition?.longitude
                .toString() ?? "0";

        String mapLink =

            "https://maps.google.com/?q="
            "$latitude,$longitude";

        String fullEmergencyMessage =

            "🚨 EMERGENCY ALERT\n\n"

            "Victim Message:\n"
            "$originalText\n\n"

            "Victim Location:\n"

            "Latitude: $latitude\n"

            "Longitude: $longitude\n\n"

            "Open In Google Maps:\n"

            "$mapLink";

        print(fullEmergencyMessage);

        MqttService.sendSOS(
          fullEmergencyMessage,
        );

        showDialog(

          context: context,

          builder: (_) {

            return AlertDialog(

              shape:
              RoundedRectangleBorder(

                borderRadius:
                BorderRadius.circular(20),
              ),

              title: const Text(
                "Emergency Detected 🚨",
              ),

              content: Text(

                "SOS Alert Sent Successfully\n\n"

                    "Victim Message:\n"
                    "$originalText\n\n"

                    "Location Shared Successfully",
              ),

              actions: [

                TextButton(

                  onPressed: () {

                    Navigator.pop(context);
                  },

                  child: const Text(
                    "OK",
                  ),
                ),
              ],
            );
          },
        );
      }
    }

    setState(() {

      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFFF5F5F5),

      appBar: AppBar(

        backgroundColor:
        Colors.white,

        elevation: 0,

        centerTitle: true,

        title: const Text(

          "AI Emergency Detection",

          style: TextStyle(

            color: Colors.black,

            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(

        padding:
        const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 20),

            const Text(

              "Enter Emergency Message",

              style: TextStyle(

                fontSize: 24,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            TextField(

              controller:
              messageController,

              maxLines: 4,

              decoration:
              InputDecoration(

                hintText:
                "Example: Help! Fire in building",

                filled: true,

                fillColor:
                Colors.white,

                border:
                OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(20),

                  borderSide:
                  BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed:
                processMessage,

                style:
                ElevatedButton.styleFrom(

                  backgroundColor:
                  Colors.red,

                  padding:
                  const EdgeInsets.symmetric(
                    vertical: 18,
                  ),

                  shape:
                  RoundedRectangleBorder(

                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                ),

                child: isLoading

                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )

                    : const Text(

                  "ANALYZE MESSAGE",

                  style: TextStyle(

                    color:
                    Colors.white,

                    fontSize: 16,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            infoCard(
              "Original Text",
              originalText,
              Colors.blue,
            ),

            const SizedBox(height: 20),

            infoCard(
              "Cleaned Text",
              cleanedText,
              Colors.green,
            ),

            const SizedBox(height: 20),

            infoCard(
              "Tokens",
              tokens.toString(),
              Colors.orange,
            ),

            const SizedBox(height: 20),

            infoCard(
              "Prediction",
              prediction,
              prediction == "Emergency"
                  ? Colors.red
                  : Colors.teal,
            ),

            const SizedBox(height: 20),

            infoCard(
              "Confidence Score",
              confidence == 0
                  ? ""
                  : confidence
                  .toStringAsFixed(2),
              Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget infoCard(

      String title,
      String value,
      Color color,
      ) {

    return Container(

      width: double.infinity,

      padding:
      const EdgeInsets.all(20),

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

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(

            title,

            style: TextStyle(

              fontSize: 18,

              fontWeight:
              FontWeight.bold,

              color: color,
            ),
          ),

          const SizedBox(height: 10),

          Text(

            value,

            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}