import 'package:flutter/material.dart';
import 'package:project/Servies/data_base_servies.dart';

class MedicalRecordScreen extends StatefulWidget {
  const MedicalRecordScreen({super.key});

  @override
  State<MedicalRecordScreen> createState() => _MedicalRecordScreenState();
}

class _MedicalRecordScreenState extends State<MedicalRecordScreen> {
  List<Map<String, dynamic>> _medicalRecords = [];

  @override
  void initState() {
    super.initState();
    _loadMedicalRecords();
  }

  void _loadMedicalRecords() async {
    final records = await DataBaseServies.getMedicalRecords();
    setState(() {
      _medicalRecords = records;
    });
  }

  void _deleteMedicalRecord(int id) async {
    await DataBaseServies.deleteMedicalRecord(id);

    setState(() {
      _medicalRecords =
          _medicalRecords.where((record) => record['id'] != id).toList();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Record deleted successfully!')),
    );
  }

  void _showAddDialog() {
    final TextEditingController doctorNameController = TextEditingController();
    final TextEditingController specialtyController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController diagnosisController = TextEditingController();
    final TextEditingController symptomsStartDateController =
        TextEditingController();
    final TextEditingController medicationController = TextEditingController();
    final TextEditingController dosageController = TextEditingController();
    final TextEditingController stockController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'Add Medical Record',
            style: TextStyle(
              fontFamily: 'PoetsenOne',
              fontSize: 20,
              color: Colors.black,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: doctorNameController,
                  decoration: const InputDecoration(labelText: 'Doctor Name'),
                ),
                TextField(
                  controller: specialtyController,
                  decoration: const InputDecoration(labelText: 'Specialty'),
                ),
                TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: 'Phone Number'),
                  keyboardType: TextInputType.phone,
                ),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: diagnosisController,
                  decoration: const InputDecoration(labelText: 'Diagnosis'),
                ),
                TextField(
                  controller: symptomsStartDateController,
                  decoration:
                      const InputDecoration(labelText: 'Symptoms Start Date'),
                ),
                TextField(
                  controller: medicationController,
                  decoration:
                      const InputDecoration(labelText: 'Prescribed Medication'),
                ),
                TextField(
                  controller: dosageController,
                  decoration: const InputDecoration(labelText: 'Dosage'),
                ),
                TextField(
                  controller: stockController,
                  decoration: const InputDecoration(labelText: 'Stock'),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final record = {
                  'doctorName': doctorNameController.text,
                  'specialty': specialtyController.text,
                  'phone': phoneController.text,
                  'email': emailController.text,
                  'diagnosis': diagnosisController.text,
                  'symptomsStartDate': symptomsStartDateController.text,
                  'medication': medicationController.text,
                  'dosage': dosageController.text,
                  'stock': stockController.text,
                };

                await DataBaseServies.insertMedicalRecord(record);

                _loadMedicalRecords();
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 239, 225, 237),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 242, 156, 150),
        title: const Text(
          'Medical Records',
          style: TextStyle(
            fontFamily: 'PoetsenOne',
            fontSize: 24,
            color: Color.fromARGB(255, 0, 0, 0),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: _medicalRecords.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 300),
                      child: Column(
                        children: [
                          Image.asset(
                            'images/pngwing.com.png',
                            height: 120,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          const Text(
                            'No records yet',
                            style: TextStyle(
                                fontFamily: 'PoetsenOne',
                                fontSize: 20,
                                color: Color.fromARGB(255, 170, 164, 164)),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: _medicalRecords.length,
                    itemBuilder: (context, index) {
                      final record = _medicalRecords[index];
                      return Padding(
                        padding: const EdgeInsets.only(
                            bottom: 5, left: 20, right: 20, top: 20),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 195, 181, 237),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ListTile(
                            title: Text(
                              'Diagnosis: ${record['diagnosis']}',
                              style: const TextStyle(
                                  fontFamily: 'PoetsenOne',
                                  fontSize: 16,
                                  color: Colors.black),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      right: 40, bottom: 23),
                                  child: Text(
                                    'startdate: ${record['symptomsStartDate']}',
                                    style: const TextStyle(
                                        fontFamily: 'PoetsenOne',
                                        fontSize: 16,
                                        color: Colors.black),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Color.fromARGB(255, 0, 0, 0),
                                    size: 20,
                                  ),
                                  onPressed: () {
                                    _deleteMedicalRecord(record['id']);
                                  },
                                ),
                              ],
                            ),
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text(record['doctorName']),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('Specialty: ${record['specialty']}'),
                                      Text('Phone: ${record['phone']}'),
                                      Text('Email: ${record['email']}'),
                                      Text('Diagnosis: ${record['diagnosis']}'),
                                      Text(
                                          'Symptoms Start Date: ${record['symptomsStartDate']}'),
                                      Text(
                                          'Medication: ${record['medication']}'),
                                      Text('Dosage: ${record['dosage']}'),
                                      Text('Stock: ${record['stock']}'),
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text('Close'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 241, 165, 161),
        onPressed: _showAddDialog,
        child: const Icon(
          Icons.add,
          color: Color.fromARGB(255, 0, 0, 0),
          size: 30,
        ),
      ),
    );
  }
}
