import 'package:flutter/material.dart';
import 'package:project/screens/add_meication_dialog.dart';
import 'package:provider/provider.dart';
import '../provider/Med_Provider.dart';
import 'package:intl/intl.dart';

class MedScreen extends StatelessWidget {
  const MedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 121, 163, 241),
        title: const Text(
          'Medications',
          style: TextStyle(
              fontFamily: 'PoetsenOne',
              fontSize: 24,
              color: Color.fromARGB(255, 0, 0, 0)),
        ),
      ),
      body: Consumer<MedProvider>(
        builder: (context, medProvider, child) {
          final medications = medProvider.medications;
          if (medications.isEmpty) {
            return Center(
              child: Column(
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 300),
                      child: SizedBox(
                        height: 100,
                        child: Image.asset(
                          'images/drug.png',
                          height: 100,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  const Text(
                    "Please enter your medication",
                    style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'PoetsenOne',
                        color: Color.fromARGB(255, 170, 164, 164)),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: medications.length,
            itemBuilder: (context, index) {
              final medication = medications[index];
              int interval = 24 ~/ medication.timesperday;
              return Padding(
                padding: const EdgeInsets.only(
                    bottom: 5, left: 20, right: 20, top: 20),
                child: Container(
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 176, 177, 243),
                      borderRadius: BorderRadius.circular(20)),
                  child: ListTile(
                    title: Text(
                      medication.name,
                      style: const TextStyle(
                          fontFamily: 'PoetsenOne',
                          fontSize: 20,
                          color: Color.fromARGB(255, 0, 0, 0)),
                    ),
                    subtitle: Text(
                      style: const TextStyle(
                          fontFamily: 'PoetsenOne',
                          fontSize: 20,
                          color: Colors.black),
                      "Dosage: ${medication.dosage} , Notes:${medication.notes}, Time: ${DateFormat('hh:mm a').format(medication.reminderTime)}, Every $interval hours",
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.black,
                            size: 20,
                          ),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: const Text(
                                    'Confirm deletion',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: 'PoetsenOne'),
                                  ),
                                  content: Text(
                                    "Are you sure you want to delete ${medication.name}?",
                                    style: const TextStyle(
                                        color: Colors.black,
                                        fontFamily: 'PoetsenOne'),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text(
                                        'Cancel',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontFamily: 'PoetsenOne'),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        medProvider
                                            .removeMedication(medication);
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text(
                                        'Delete',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontFamily: 'PoetsenOne'),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF86A8E7),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AddMedicationDialog();
            },
          );
        },
        child: const Icon(
          Icons.add,
          color: Color.fromARGB(255, 0, 0, 0),
          size: 30,
        ),
      ),
    );
  }
}
