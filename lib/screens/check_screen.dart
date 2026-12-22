import 'package:flutter/material.dart';
import 'package:project/provider/Med_Provider.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class CheckScreen extends StatefulWidget {
  const CheckScreen({super.key});

  @override
  State<CheckScreen> createState() => _CheckScreenState();
}

class _CheckScreenState extends State<CheckScreen> {
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 243, 243, 255),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 236, 157, 171),
        title: const Text(
          'Today',
          style: TextStyle(
            fontFamily: 'PoetsenOne',
            fontSize: 24,
            color: Color.fromARGB(255, 0, 0, 0),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TableCalendar(
              focusedDay: _selectedDate,
              firstDay: DateTime.utc(2000, 1, 1),
              lastDay: DateTime.utc(2100, 12, 31),
              calendarFormat: CalendarFormat.week,
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  fontFamily: 'PoetsenOne',
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
              daysOfWeekStyle: const DaysOfWeekStyle(
                weekdayStyle: TextStyle(
                  fontFamily: 'PoetsenOne',
                  color: Colors.grey,
                ),
                weekendStyle: TextStyle(
                  fontFamily: 'PoetsenOne',
                  color: Colors.red,
                ),
              ),
              calendarStyle: const CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: Color.fromARGB(255, 236, 157, 171),
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: Color.fromARGB(255, 188, 180, 230),
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: TextStyle(
                  fontFamily: 'PoetsenOne',
                  color: Colors.white,
                ),
              ),
              selectedDayPredicate: (day) {
                return isSameDay(_selectedDate, day);
              },
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDate = selectedDay;
                });
              },
            ),
          ),
          Expanded(
            child: Consumer<MedProvider>(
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
                              child: Image.asset('images/medicine (1).png'),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        const Text(
                          "No medication Today",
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
                          color: const Color.fromARGB(255, 188, 180, 230),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListTile(
                          title: Text(
                            medication.name,
                            style: const TextStyle(
                                fontFamily: 'PoetsenOne',
                                fontSize: 20,
                                color: Colors.black),
                          ),
                          subtitle: Text(
                            "Dosage: ${medication.dosage} , Notes:${medication.notes}, Time: ${DateFormat('hh:mm a').format(medication.reminderTime)}, Every $interval hours",
                            style: const TextStyle(
                                fontFamily: 'PoetsenOne',
                                fontSize: 20,
                                color: Colors.black),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
