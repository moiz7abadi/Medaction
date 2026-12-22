import 'package:flutter/material.dart';
import 'package:project/Servies/local_notifcation_servies.dart';
import 'package:provider/provider.dart';
import '../models/Med_constructer.dart';
import '../provider/Med_Provider.dart';

class AddMedicationDialog extends StatefulWidget {
  const AddMedicationDialog({super.key});

  @override
  _AddMedicationDialogState createState() => _AddMedicationDialogState();
}

class _AddMedicationDialogState extends State<AddMedicationDialog> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController notesController = TextEditingController();
  final TextEditingController dosageController = TextEditingController();
  final TextEditingController timesperdayController = TextEditingController();
  DateTime? reminderTime;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Add medication',
        style: TextStyle(fontFamily: 'PoetsenOne', fontSize: 20),
      ),
      content: SizedBox(
        width: 300,
        height: 350,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  labelStyle: TextStyle(
                    fontFamily: 'PoetsenOne',
                    color: Color.fromARGB(255, 123, 130, 133),
                  ),
                ),
              ),
              TextField(
                controller: timesperdayController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'times per day',
                  labelStyle: TextStyle(
                    fontFamily: 'PoetsenOne',
                    color: Color.fromARGB(255, 123, 130, 133),
                  ),
                ),
              ),
              TextField(
                controller: dosageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Dosage',
                  labelStyle: TextStyle(
                    fontFamily: 'PoetsenOne',
                    color: Color.fromARGB(255, 123, 130, 133),
                  ),
                ),
              ),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'notes',
                  labelStyle: TextStyle(
                    fontFamily: 'PoetsenOne',
                    color: Color.fromARGB(255, 123, 130, 133),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                  const Color.fromARGB(255, 240, 55, 95),
                )),
                onPressed: () async {
                  if (timesperdayController.text.isEmpty ||
                      int.tryParse(timesperdayController.text) == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text(
                              'Please enter a valid number for "How Many Times"')),
                    );
                    return;
                  }

                  final time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (time != null) {
                    setState(() {
                      reminderTime = DateTime.now()
                          .copyWith(hour: time.hour, minute: time.minute);
                    });
                  }
                },
                child: const Text(
                  'Pick Time',
                  style: TextStyle(
                      fontFamily: 'PoetsenOne',
                      color: Color.fromARGB(255, 255, 255, 255)),
                ),
              ),
              if (reminderTime != null)
                Text(
                  'Time: ${reminderTime!.hour}:${reminderTime!.minute.toString().padLeft(2, '0')}',
                  style: const TextStyle(fontFamily: 'PoetsenOne'),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text(
            'Cancel',
            style: TextStyle(color: Colors.black, fontFamily: 'PoetsenOne'),
          ),
        ),
        Consumer<MedProvider>(
          builder: (context, medProvider, child) {
            return TextButton(
              onPressed: () {
                if (nameController.text.isEmpty ||
                    notesController.text.isEmpty ||
                    timesperdayController.text.isEmpty ||
                    dosageController.text.isEmpty ||
                    reminderTime == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Make sure to fill in all fields')),
                  );
                  return;
                }

                int howManyTimes = int.parse(timesperdayController.text);
                int interval = 24 ~/ howManyTimes;

                final medication = MedConstructer(
                  name: nameController.text,
                  notes: notesController.text,
                  timesperday: howManyTimes,
                  dosage: int.parse(dosageController.text),
                  reminderTime: reminderTime!,
                );

                medProvider.addMedication(medication);

                for (int i = 0; i < howManyTimes; i++) {
                  DateTime scheduledTime =
                      reminderTime!.add(Duration(hours: i * interval));
                  int notificationId =
                      scheduledTime.millisecondsSinceEpoch ~/ 1000 + i;
                  LocalNotificationService.scheduleNotification(
                    title: 'Pill time',
                    body: 'Time to Take: ${nameController.text}',
                    scheduledTime: scheduledTime,
                    notificationId: notificationId,
                  );
                }

                Navigator.of(context).pop();
              },
              child: const Text(
                'Add',
                style: TextStyle(color: Colors.black, fontFamily: 'PoetsenOne'),
              ),
            );
          },
        ),
      ],
    );
  }
}
