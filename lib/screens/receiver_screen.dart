import 'package:flutter/material.dart';

import 'package:mqtt_client/mqtt_client.dart';

import '../services/mqtt_service.dart';

class ReceiverScreen extends StatefulWidget {

  const ReceiverScreen({super.key});

  @override
  State<ReceiverScreen> createState() =>
      _ReceiverScreenState();
}

class _ReceiverScreenState
    extends State<ReceiverScreen> {

  String latestMessage =
      "No Alerts Yet";

  @override
  void initState() {

    super.initState();

    listenForMessages();
  }

  void listenForMessages() {

    MqttService.client.updates!.listen((messages) {

      final recMess =
      messages[0].payload
      as MqttPublishMessage;

      final payload =

      MqttPublishPayload
          .bytesToStringAsString(

        recMess.payload.message,
      );

      setState(() {

        latestMessage = payload;
      });

      showDialog(

        context: context,

        builder: (_) {

          return AlertDialog(

            backgroundColor:
            Colors.red.shade100,

            shape:
            RoundedRectangleBorder(

              borderRadius:
              BorderRadius.circular(20),
            ),

            title: const Text(

              "🚨 EMERGENCY ALERT",
            ),

            content: Text(

              payload,

              style: const TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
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
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor:
        Colors.red,

        title: const Text(
          "SOS Receiver",
        ),
      ),

      body: Center(

        child: Padding(

          padding:
          const EdgeInsets.all(20),

          child: Column(

            mainAxisAlignment:
            MainAxisAlignment.center,

            children: [

              const Icon(

                Icons.warning,

                size: 120,

                color: Colors.red,
              ),

              const SizedBox(height: 30),

              const Text(

                "Waiting For SOS Alerts",

                style: TextStyle(

                  fontSize: 28,

                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              Container(

                padding:
                const EdgeInsets.all(20),

                decoration:
                BoxDecoration(

                  color:
                  Colors.red.shade50,

                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: Text(

                  latestMessage,

                  textAlign:
                  TextAlign.center,

                  style: const TextStyle(

                    fontSize: 20,

                    fontWeight:
                    FontWeight.bold,

                    color: Colors.red,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}