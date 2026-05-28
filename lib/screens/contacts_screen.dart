import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() =>
      _ContactsScreenState();
}

class _ContactsScreenState
    extends State<ContactsScreen> {

  List<Map<String, String>> contacts = [];

  final TextEditingController
  nameController =
  TextEditingController();

  final TextEditingController
  phoneController =
  TextEditingController();

  @override
  void initState() {
    super.initState();

    loadContacts();
  }

  /// LOAD CONTACTS
  Future<void> loadContacts() async {

    final prefs =
    await SharedPreferences.getInstance();

    final data =
    prefs.getString("contacts");

    if (data != null) {

      List decoded =
      jsonDecode(data);

      setState(() {

        contacts =
            decoded.map((e) =>
        Map<String, String>.from(e))
                .toList();
      });
    }
  }

  /// SAVE CONTACTS
  Future<void> saveContacts() async {

    final prefs =
    await SharedPreferences.getInstance();

    prefs.setString(
      "contacts",
      jsonEncode(contacts),
    );
  }

  /// ADD CONTACT
  void addContact() {

    if (nameController.text.isEmpty ||
        phoneController.text.isEmpty) {
      return;
    }

    setState(() {

      contacts.add({

        "name":
        nameController.text,

        "phone":
        phoneController.text,
      });
    });

    saveContacts();

    nameController.clear();
    phoneController.clear();

    Navigator.pop(context);
  }

  /// DELETE CONTACT
  void deleteContact(int index) {

    setState(() {
      contacts.removeAt(index);
    });

    saveContacts();
  }

  /// CALL CONTACT
  Future<void> callContact(
      String number,
      ) async {

    final Uri phoneUri =
    Uri(
      scheme: 'tel',
      path: number,
    );

    if (await canLaunchUrl(phoneUri)) {

      await launchUrl(phoneUri);

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Could not launch dialer",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFFF5F5F5),

      appBar: AppBar(

        backgroundColor: Colors.white,

        elevation: 0,

        title: const Text(
          "Emergency Contacts",

          style: TextStyle(
            color: Colors.black,
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),

      floatingActionButton:
      FloatingActionButton(

        backgroundColor: Colors.red,

        onPressed: () {

          showDialog(

            context: context,

            builder: (context) {

              return AlertDialog(

                title: const Text(
                  "Add Contact",
                ),

                content: Column(

                  mainAxisSize:
                  MainAxisSize.min,

                  children: [

                    TextField(

                      controller:
                      nameController,

                      decoration:
                      const InputDecoration(
                        hintText:
                        "Name",
                      ),
                    ),

                    const SizedBox(height: 15),

                    TextField(

                      controller:
                      phoneController,

                      keyboardType:
                      TextInputType.phone,

                      decoration:
                      const InputDecoration(
                        hintText:
                        "Phone Number",
                      ),
                    ),
                  ],
                ),

                actions: [

                  ElevatedButton(

                    onPressed:
                    addContact,

                    child: const Text(
                      "Save",
                    ),
                  ),
                ],
              );
            },
          );
        },

        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),

      body: contacts.isEmpty

          ? const Center(
        child: Text(
          "No emergency contacts added",
        ),
      )

          : ListView.builder(

        padding:
        const EdgeInsets.all(20),

        itemCount:
        contacts.length,

        itemBuilder:
            (context, index) {

          return Container(

            margin:
            const EdgeInsets.only(
              bottom: 15,
            ),

            padding:
            const EdgeInsets.all(18),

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

                  backgroundColor:
                  Colors.red,

                  child: Text(

                    contacts[index]["name"]!
                        [0]
                        .toUpperCase(),

                    style:
                    const TextStyle(
                      color:
                      Colors.white,
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(

                  child: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Text(

                        contacts[index]["name"]!,

                        style:
                        const TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        contacts[index]["phone"]!,
                      ),
                    ],
                  ),
                ),

                Row(

                  mainAxisSize:
                  MainAxisSize.min,

                  children: [

                    IconButton(

                      onPressed: () {

                        callContact(
                          contacts[index]["phone"]!,
                        );
                      },

                      icon: const Icon(
                        Icons.call,
                        color: Colors.green,
                      ),
                    ),

                    IconButton(

                      onPressed: () {
                        deleteContact(index);
                      },

                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}